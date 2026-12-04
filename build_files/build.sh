#!/bin/bash
set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

# Discourse forum launcher
rm -f /usr/share/applications/discourse.desktop
# Bazzite Documentation launcher
rm -f /usr/share/applications/bazzite-documentation.desktop
# Bazzite System Update launcher (ujust update)
rm -f /usr/share/applications/system-update.desktop

# remove apps
dnf remove -y \
  konsole \
  lutris \
  waydroid \
  waydroid-nvidia \
  waydroid-selinux \
  input-remapper \
  bazzite-portal

# Base packages
dnf5 install -y \
  git \
  neovim \
  tmux \
  zsh

# General packages
dnf5 install -y \
  brave-origin \
  kitty

# Terra packages
dnf5 install -y --from-repo=terra \
  zed

# Just recipes
echo "Adding Aries OS just recipes"
echo "import \"/usr/share/aries-os/just/aries.just\"" >>/usr/share/ublue-os/just/60-custom.just

systemctl enable podman.socket
