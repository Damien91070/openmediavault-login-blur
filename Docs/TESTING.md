# OMV 8 acceptance tests

Use a disposable OMV 8 VM with a snapshot and console access. Do not start on a production NAS.

## Before installation

Record OMV version, nginx -t, dpkg -V openmediavault, and the original login appearance. Ensure no previous manual loginblur.conf or loginblur.css is present. Download the CI artifact and inspect it with dpkg-deb --info and dpkg-deb --contents.

## Install

Install the beta with apt install ./openmediavault-login-blur_1.0.0~beta1-1_all.deb. Verify nginx -t, systemctl is-active nginx openmediavault-engined, and omv-confdbadm read conf.system.loginblur. Check the Workbench menu, French translation and all eight defaults.

## Functional checks

- Save and apply changed values; verify the generated CSS and injected stylesheet link over HTTP and HTTPS where enabled.
- Check normal login, empty username, invalid credentials, password visibility and native button styling.
- Check minimum and maximum numeric values and rejection of invalid HEX colors.
- Reset defaults, confirm, apply and verify values.
- Disable and apply; confirm the original appearance and absence of generated files.
- Re-enable, deploy nginx using omv-salt deploy run nginx, and confirm the effect survives.
- Reinstall the same package and verify settings persist.
- Remove and reinstall; verify retained settings. Purge and reinstall; verify defaults.
- Compare dpkg -V openmediavault with the baseline.

## Recovery

If Workbench becomes inaccessible, use the VM console or SSH. Inspect nginx -t and journalctl -u nginx. If the generated include is the cause, move it outside the include directory, validate nginx and reload. Restore the VM snapshot if necessary.

## Release gate

Publish a stable release only after all acceptance checks pass and any failures are fixed. CI tests simulate Nginx and do not replace this checklist.
