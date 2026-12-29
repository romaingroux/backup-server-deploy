#!/bin/bash
set -eu

# Installs the tools needed to clone and build the backup software on
# Raspberry Pi: git, make, dpkg-dev, binutils and curl with apt, and uv with
# its official standalone installer, for the user running this script.
#
# Args:
# none

# the uv version to install
uv_version="0.7.13"
# the path where the uv standalone installer puts the uv executable
uv_bin="$HOME/.local/bin/uv"

sudo apt install -y git make dpkg-dev binutils curl

# install uv, the installer does not modify the PATH of the current shell
curl -LsSf "https://astral.sh/uv/${uv_version}/install.sh" | sh

if ! "$uv_bin" --version; then
    echo "error, uv ${uv_version} is not installed at $uv_bin" 1>&2
    exit 1
fi
