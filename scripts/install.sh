set -xeuo pipefail
alias dnf='dnf -y'

dnf install https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
dnf install akmod-nvidia xorg-x11-drv-nvidia-cuda vulkan xorg-x11-drv-nvidia-cuda-libs libva-nvidia-driver libva-utils vdpauinfo
akmods --force --kernels "$(rpm -q --queryformat "%{VERSION}-%{RELEASE}.%{ARCH}" kernel)"

dnf install dnf5-plugins
dnf copr enable gundulabs/gaze

dnf install \
    default-fonts langpacks-en \
    power-profiles-daemon \
    gdm gnome-shell gnome-shell-extension-appindicator gnome-terminal nautilus \
    gaze gaze-gui gaze-gnome-extension \
    steam gamescope gamemode \
    flatpak vim-enhanced git

authselect select gaze with-face-simultaneous with-silent-lastlog --force
systemctl enable gdm.service
systemctl disable bootc-fetch-apply-updates.timer

rm -rf /var/{log,lib}/* /run/dnf /run/selinux-policy
