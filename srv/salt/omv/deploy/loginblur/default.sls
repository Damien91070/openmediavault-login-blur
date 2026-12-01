# SPDX-License-Identifier: GPL-3.0-or-later
{% set config = salt['omv_conf.get']('conf.system.loginblur') %}
{% if config.enable | to_bool %}
loginblur_stage:
  file.directory:
    - name: /run/omv-loginblur
    - user: root
    - group: root
    - mode: '0700'

loginblur_css:
  file.managed:
    - name: /run/omv-loginblur/loginblur.css
    - source: salt://{{ tpldir }}/files/loginblur.css.j2
    - template: jinja
    - context:
        config: {{ config | json }}
    - mode: '0600'
    - require:
      - file: loginblur_stage

loginblur_apply:
  cmd.run:
    - name: |
        set -eu
        revision=$(sha256sum /run/omv-loginblur/loginblur.css | cut -d ' ' -f 1)
        printf '%s\n' "sub_filter '</head>' '<link rel=\"stylesheet\" href=\"/assets/loginblur.css?v=$revision\"></head>';" 'sub_filter_once on;' > /run/omv-loginblur/loginblur.conf
        /bin/sh /usr/share/openmediavault/loginblur/deploy.sh enable /run/omv-loginblur/loginblur.css /run/omv-loginblur/loginblur.conf
    - shell: /bin/sh
    - require:
      - file: loginblur_css
{% else %}
loginblur_apply:
  cmd.run:
    - name: /bin/sh /usr/share/openmediavault/loginblur/deploy.sh disable
{% endif %}
