# Login Blur architecture

Target: OpenMediaVault 8 / Debian 13. Package: `openmediavault-login-blur`.

## Validated prototype

An independent CSS file at `/var/www/openmediavault/assets/loginblur.css` is linked dynamically through `/etc/nginx/openmediavault-webgui.d/loginblur.conf`:

```nginx
sub_filter '</head>' '<link rel="stylesheet" href="/assets/loginblur.css"></head>';
sub_filter_once on;
```

HTTP and HTTPS injection, CSS HTTP 200, and persistence after `omv-salt deploy run nginx` were verified on OMV 8.8.0-2. Core index.html remained unchanged. Actual compressed response headers and browser rendering remain to be verified.

## Planned implementation

Native Workbench settings, validated RPC and ConfDB, Salt deployment, generated CSS, safe nginx configuration validation and reload. Defaults: blur 20px, opacity 30%, radius 12px, background #191919, white text, border opacity 15%. No APT hooks or core file patches. Installation, upgrade, removal and purge must be tested before stable release.
