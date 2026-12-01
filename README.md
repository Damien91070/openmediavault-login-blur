# OpenMediaVault Login Blur

Experimental plugin for OpenMediaVault 8 (Debian 13) providing a configurable glass effect on the login form without editing original Workbench HTML or JavaScript.

## Features and defaults

| Setting | Default | Range |
|---|---|---|
| Enabled | Yes | Yes / No |
| Blur | 20 px | 0–50 |
| Background opacity | 30% | 0–100 |
| Corner radius | 12 px | 0–30 |
| Background | #191919 | HEX |
| Text | #FFFFFF | HEX |
| Border | Enabled | Yes / No |
| Border opacity | 15% | 0–100 |

The intended configuration page is System > Workbench > Login Blur. Save settings and apply pending changes. Reset to defaults restores all eight settings after confirmation; apply pending changes afterwards. English and French interface strings are provided.

## Status

**Experimental beta: do not install on a production NAS yet.** GitHub Actions builds the Debian package and tests deployment with simulated Nginx commands. Real OMV integration remains unverified.

The plugin uses the existing Nginx WebGUI include directory and attempts to restore previous generated files if validation or reload fails. Future OMV releases may require CSS selector changes. Wallpaper management is not included.

## Documentation

- [Architecture](Docs/ARCHITECTURE.md)
- [French user guide](Docs/UTILISATION.md)

## License

GPL-3.0-or-later.
