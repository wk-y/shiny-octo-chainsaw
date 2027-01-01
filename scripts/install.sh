set -xeuo pipefail

dnf install -y \
    langpacks-en \
    power-profiles-daemon \
    gdm gnome-shell gnome-shell-extension-appindicator gnome-terminal nautilus \
    flatpak vim-enhanced

systemctl enable gdm.service

rm -rf /run/dnf
rm -rf /var/{log,lib}/*
