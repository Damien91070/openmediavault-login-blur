# OpenMediaVault Login Blur

Plugin for OpenMediaVault 8 (Debian 13) providing a configurable glass effect on the login form without editing original Workbench HTML or JavaScript.

## Installation

Download the Debian package from [Releases](https://github.com/Damien91070/openmediavault-login-blur/releases).

```sh
apt install ./openmediavault-login-blur_1.0.2-1_all.deb
```

Remove with `apt remove openmediavault-login-blur`, or purge settings with `apt purge openmediavault-login-blur`.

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

The configuration page is System > Workbench > Login Blur. Save settings and apply pending changes. Reset to defaults restores all eight settings after confirmation; apply pending changes afterwards. English and French interface strings are provided.

## Settings explained

- **Enabled:** turns customization on or off; disabling restores the native login appearance without discarding settings.
- **Blur:** 0 px is sharp, 20 px is moderate, 50 px is strong. Recommended: 15–25 px.
- **Background opacity:** 0% is transparent, 30% translucent, 100% opaque (hides the blur). Recommended: 20–35%.
- **Corner radius:** 0 px square, 12 px moderately rounded, 30 px very rounded.
- **Background color:** #191919 charcoal, #000000 black, #FFFFFF white, #0D47A1 dark blue, #1B5E20 dark green.
- **Text color:** #FFFFFF for dark backgrounds, #191919 for light backgrounds. Native button and validation styling are intended to remain unchanged. Choose contrasting colors; saturated backgrounds may reduce native error-message readability.
- **Border:** optional white 1 px outline.
- **Border opacity:** 0% invisible, 15% subtle, 50% prominent, 100% opaque.

![Illustrative settings comparisons](Docs/settings-examples.svg)

## Interactive simulator

**[Launch the interactive simulator](https://damien91070.github.io/openmediavault-login-blur/Docs/simulator.html)** — opens directly in your browser, no download required.

It supports English and French, all eight settings, reset and JSON export. It does not connect to your NAS. Preview is illustrative.

For offline use, [download the standalone HTML](https://raw.githubusercontent.com/Damien91070/openmediavault-login-blur/main/Docs/simulator.html) and save it as simulator.html.

## Status

**Version 1.0.2 — MDC compatibility update.** Validated by the maintainer on OMV 8.9.1, including legacy UI compatibility and Salt cache invalidation. Supports legacy and MDC cards, improves field contrast, invalidates the cached Salt template on installation and displays package version and changelog date in settings. Version 1.0.1 was the reset confirmation fix. The missing Yes/No buttons in 1.0.0 were fixed and the correction tested on OMV 8.8.0-2. Beta 2 was tested on OMV 8.8.0-2: installation, rendering, French UI, disabling, reset, Nginx redeployment and purge. GitHub Actions also tests simulated deployment rollback. Other OMV versions and browsers are not exhaustively tested.

The plugin uses the existing Nginx WebGUI include directory and attempts to restore previous generated files if validation or reload fails. Future OMV releases may require CSS selector changes. Wallpaper management is not included.

## Documentation

- [Architecture](Docs/ARCHITECTURE.md)
- [French user guide](Docs/UTILISATION.md)

## License

GPL-3.0-or-later.
