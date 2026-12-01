# SPDX-License-Identifier: GPL-3.0-or-later
include:
  - .{{ salt['pillar.get']('deploy_loginblur', 'default') }}
