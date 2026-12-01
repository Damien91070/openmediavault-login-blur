#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
set -eu
umask 077
css=/var/www/openmediavault/assets/loginblur.css
conf=/etc/nginx/openmediavault-webgui.d/loginblur.conf
exec 9>/run/lock/omv-loginblur.lock
flock -x 9
case "${1:-}" in
 enable) test "$#" -eq 3; test -f "$2"; test -f "$3" ;;
 disable) test "$#" -eq 1 ;;
 *) exit 2 ;;
esac
nginx -t
backup=$(mktemp -d)
trap 'rm -rf "$backup"' EXIT
for file in "$css" "$conf"; do
    if [ -e "$file" ]; then
        cp -p "$file" "$backup/$(basename "$file")"
    fi
done
restore() {
    for file in "$css" "$conf"; do
        saved="$backup/$(basename "$file")"
        if [ -f "$saved" ]; then
            cp -p "$saved" "$file" || return 1
        else
            rm -f "$file" || return 1
        fi
    done
}
apply() {
    if [ "$1" = enable ]; then
        install -m 0644 "$2" "$css" || return 1
        install -m 0644 "$3" "$conf" || return 1
    else
        rm -f "$conf" "$css" || return 1
    fi
    nginx -t && systemctl reload nginx
}
if ! apply "$@"; then
    echo "Login Blur deployment failed; restoring previous files." >&2
    if ! restore || ! nginx -t || ! systemctl reload nginx; then
        trap - EXIT
        echo "Rollback failed; backup retained at $backup" >&2
    fi
    exit 1
fi
