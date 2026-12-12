#!/usr/bin/env sh

set -o errexit -o nounset

msg "Installing dependencies..."

INST="xbps-install -Su"
PKGS="pass openssh python3 ansible sshpass git go ruby unzip tar xz stow curl make xfontsel"

$AUTH $INST $PKGS &&
     runit_start "sshd"
