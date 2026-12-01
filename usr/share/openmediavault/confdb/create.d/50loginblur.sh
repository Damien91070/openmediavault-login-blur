#!/usr/bin/env dash
# SPDX-License-Identifier: GPL-3.0-or-later
set -e
if ! omv-confdbadm exists conf.system.loginblur; then
    omv-confdbadm read --defaults conf.system.loginblur | omv-confdbadm update conf.system.loginblur -
fi
