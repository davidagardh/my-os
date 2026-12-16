#!/bin/bash

set -ouex pipefail

mkdir /var/opt /var/roothome

### Install packages

# use negativo17 for 3rd party packages with higher priority than default
dnf5 config-manager addrepo --from-repofile="https://negativo17.org/repos/fedora-multimedia.repo"
dnf5 config-manager setopt fedora-multimedia.priority=90
# Disable openh264 since negativo17's ffmpeg-libs does it better
dnf5 config-manager setopt fedora-cisco-openh264.enabled=0

# Installs packages from fedora repos
dnf5 install -y \
	NetworkManager-openconnect-gnome \
	ansible-core \
	ddcutil \
	btrbk \
	distrobox \
	ffmpeg-libs \
	fish \
	fzf \
	lm_sensors \
	lshw \
	podman-compose \
	subscription-manager \
	tcpdump \
	tmux \
	vim \
	virt-manager \
	ydotool \
	zoxide

dnf5 remove -y toolbox

/ctx/1password.sh

cp /ctx/cosign.pub /etc/pki/davidagardh-cosign.pub
rsync -r /ctx/root_files/ /
rm /etc/profile.d/nano-default-editor.sh

systemctl enable rpm-ostreed-automatic.timer

/ctx/lint-fixes.sh

