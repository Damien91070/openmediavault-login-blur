# Login Blur — Guide utilisateur

Version 1.0.1 pour OMV 8 sous Debian 13. Tests fonctionnels réalisés avec la bêta 2 sur OMV 8.8.0-2.

## Installation

Télécharger le paquet depuis les [releases](https://github.com/Damien91070/openmediavault-login-blur/releases).

```sh
apt install ./openmediavault-login-blur_1.0.1-1_all.deb
```

## Configuration

Système > Workbench > Login Blur. Enregistrer les paramètres puis appliquer les changements en attente.

| Paramètre | Défaut | Plage |
|---|---|---|
| Activation | Oui | Oui / Non |
| Flou | 20 px | 0–50 |
| Opacité | 30 % | 0–100 |
| Arrondi | 12 px | 0–30 |
| Fond | #191919 | HEX |
| Texte | #FFFFFF | HEX |
| Bordure | Oui | Oui / Non |
| Opacité bordure | 15 % | 0–100 |

La version 1.0.1 corrige l’absence des boutons Oui/Non dans la confirmation, correctif testé sur OMV 8.8.0-2.

Le bouton « Rétablir les valeurs par défaut » restaure ces huit paramètres après confirmation. Appliquer ensuite les changements en attente.

## Explication des paramètres

- **Activé :** active la personnalisation ; désactiver restaure le formulaire natif sans effacer les réglages.
- **Flou :** 0 px net, 20 px modéré, 50 px intense. Conseil : 15–25 px.
- **Opacité du fond :** 0 % transparent, 30 % translucide, 100 % opaque (masque le flou). Conseil : 20–35 %.
- **Rayon :** 0 px angles droits, 12 px arrondis modérés, 30 px très arrondis.
- **Fond :** #191919 anthracite, #000000 noir, #FFFFFF blanc, #0D47A1 bleu foncé, #1B5E20 vert foncé.
- **Texte :** #FFFFFF sur fond sombre, #191919 sur fond clair. Le bouton et les couleurs de validation doivent conserver leur style natif.
- **Bordure :** contour blanc facultatif de 1 px.
- **Opacité de bordure :** 0 % invisible, 15 % discret, 50 % marqué, 100 % opaque.

![Exemples visuels](settings-examples.svg)

## Simulateur interactif

**[Ouvrir le simulateur interactif](https://damien91070.github.io/openmediavault-login-blur/Docs/simulator.html)** — directement dans le navigateur, sans téléchargement.

Sélectionner Français. Les huit paramètres, la réinitialisation et l'export JSON sont disponibles. Aucune connexion au NAS ; aperçu indicatif.

Pour une utilisation hors ligne, [télécharger le fichier HTML](https://raw.githubusercontent.com/Damien91070/openmediavault-login-blur/main/Docs/simulator.html) et l'enregistrer sous simulator.html.

## Diagnostic

```sh
nginx -t
systemctl status nginx --no-pager
journalctl -u nginx -n 50 --no-pager
```

Fichiers générés par le plugin :

- /etc/nginx/openmediavault-webgui.d/loginblur.conf
- /var/www/openmediavault/assets/loginblur.css

Le script tente de restaurer les fichiers précédents si la validation ou le rechargement échoue. Une interruption brutale n'est pas couverte par les tests actuels. Si le rollback échoue, consulter le chemin de sauvegarde indiqué dans le message d'erreur.

## Désinstallation

```sh
apt remove openmediavault-login-blur
```

Pour supprimer également les paramètres ConfDB :

```sh
apt purge openmediavault-login-blur
```

La purge a été validée sur OMV 8.8.0-2 avec la bêta 2.
