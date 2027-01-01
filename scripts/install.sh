set -xeuo pipefail
alias dnf='dnf -y'

dnf install dnf5-plugins
dnf copr enable gundulabs/gaze

dnf install \
    langpacks-en \
    power-profiles-daemon \
    gdm gnome-shell gnome-shell-extension-appindicator gnome-terminal nautilus \
    gaze gaze-gui gaze-gnome-extension \
    flatpak vim-enhanced

authselect select gaze with-face-simultaneous with-silent-lastlog --force
systemctl enable gdm.service

rm -rf /run/dnf
rm -rf /var/{log,lib}/*
