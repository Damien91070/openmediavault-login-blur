import os
import pathlib
import subprocess
import tempfile
import unittest

SOURCE = pathlib.Path(__file__).resolve().parents[1] / "usr/share/openmediavault/loginblur/deploy.sh"

class DeployTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.root = pathlib.Path(self.tmp.name)
        self.css = self.root / "loginblur.css"
        self.conf = self.root / "loginblur.conf"
        self.newcss = self.root / "new.css"
        self.newconf = self.root / "new.conf"
        self.newcss.write_text("new css")
        self.newconf.write_text("new conf")
        self.script = self.root / "deploy.sh"
        self.script.write_text(SOURCE.read_text().replace(
            "/var/www/openmediavault/assets/loginblur.css", str(self.css)).replace(
            "/etc/nginx/openmediavault-webgui.d/loginblur.conf", str(self.conf)).replace(
            "/run/lock/omv-loginblur.lock", str(self.root / "lock")))
        self.env = dict(os.environ, PATH=str(self.root) + ":" + os.environ["PATH"],
                        TEST_CONF=str(self.conf), FAIL_TEST="0", FAIL_RELOAD="0")
        for name, body in {
            "nginx": 'if [ "$FAIL_TEST" = 1 ] && grep -q "new conf" "$TEST_CONF" 2>/dev/null; then exit 1; fi\nexit 0',
            "systemctl": 'if [ "$FAIL_RELOAD" = 1 ] && grep -q "new conf" "$TEST_CONF" 2>/dev/null; then exit 1; fi\nexit 0',
        }.items():
            p = self.root / name
            p.write_text("#!/bin/sh\n" + body + "\n")
            p.chmod(0o755)

    def deploy(self, mode="enable"):
        args = ["/bin/sh", str(self.script), mode]
        if mode == "enable":
            args += [str(self.newcss), str(self.newconf)]
        return subprocess.run(args, env=self.env, capture_output=True, text=True)

    def seed(self):
        self.css.write_text("old css")
        self.conf.write_text("old conf")

    def test_enable(self):
        self.assertEqual(self.deploy().returncode, 0)
        self.assertEqual(self.css.read_text(), "new css")
        self.assertEqual(self.conf.read_text(), "new conf")

    def test_disable(self):
        self.seed()
        self.assertEqual(self.deploy("disable").returncode, 0)
        self.assertFalse(self.css.exists())
        self.assertFalse(self.conf.exists())

    def test_validation_rollback(self):
        self.seed()
        self.env["FAIL_TEST"] = "1"
        self.assertNotEqual(self.deploy().returncode, 0)
        self.assertEqual(self.css.read_text(), "old css")
        self.assertEqual(self.conf.read_text(), "old conf")

    def test_reload_rollback(self):
        self.seed()
        self.env["FAIL_RELOAD"] = "1"
        self.assertNotEqual(self.deploy().returncode, 0)
        self.assertEqual(self.css.read_text(), "old css")
        self.assertEqual(self.conf.read_text(), "old conf")

    def test_first_install_failure(self):
        self.env["FAIL_TEST"] = "1"
        self.assertNotEqual(self.deploy().returncode, 0)
        self.assertFalse(self.css.exists())
        self.assertFalse(self.conf.exists())

if __name__ == "__main__":
    unittest.main()
