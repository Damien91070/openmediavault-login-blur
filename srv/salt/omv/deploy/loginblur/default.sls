# SPDX-License-Identifier: GPL-3.0-or-later
{% set config = salt['omv_conf.get']('conf.system.loginblur') %}
{% set revision = salt['hashutil.sha256_digest'](config | json) %}
{% if config.enable | to_bool %}
loginblur_css:
  file.managed:
    - name: /var/www/openmediavault/assets/loginblur.css
    - source: salt://{{ tpldir }}/files/loginblur.css.j2
    - template: jinja
    - context:
        config: {{ config | json }}
    - user: root
    - group: root
    - mode: '0644'

loginblur_nginx:
  file.managed:
    - name: /etc/nginx/openmediavault-webgui.d/loginblur.conf
    - contents: |
        sub_filter '</head>' '<link rel="stylesheet" href="/assets/loginblur.css?v={{ revision }}"></head>';
        sub_filter_once on;
    - user: root
    - group: root
    - mode: '0644'
    - require:
      - file: loginblur_css
{% else %}
loginblur_nginx:
  file.absent:
    - name: /etc/nginx/openmediavault-webgui.d/loginblur.conf

loginblur_css:
  file.absent:
    - name: /var/www/openmediavault/assets/loginblur.css
    - require:
      - file: loginblur_nginx
{% endif %}

loginblur_validate_nginx:
  cmd.run:
    - name: nginx -t
    - require:
      - file: loginblur_nginx
      - file: loginblur_css

loginblur_reload_nginx:
  cmd.run:
    - name: systemctl reload nginx
    - require:
      - cmd: loginblur_validate_nginx
