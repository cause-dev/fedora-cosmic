#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1

# this installs a package from fedora repos
dnf5 install -y tmux fish android-tools bat lsd \
                docker-compose podman-docker \
                libatomic # Dependency for nodejs



# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging


# mise installation
curl -fsSL https://mise.run | MISE_INSTALL_PATH=/usr/bin/mise sh \
            && rm -rf /root/.local/share/mise /root/.local/bin/mise

# Install AdwaitaMono Nerd Font
NERD_FONT_REPO="ryanoasis/nerd-fonts"
FONT_NAME="AdwaitaMono"
mkdir -p "/usr/share/fonts/nerd-fonts/${FONT_NAME}"
curl -fsSL "https://github.com/${NERD_FONT_REPO}/releases/latest/download/${FONT_NAME}.tar.xz" \
  | tar -xJ -C "/usr/share/fonts/nerd-fonts/${FONT_NAME}" --wildcards '*.ttf'

# Remove packages
dnf5 remove -y cosmic-player

# Enable unit files
systemctl disable bootc-fetch-apply-updates.timer
systemctl enable podman.socket
