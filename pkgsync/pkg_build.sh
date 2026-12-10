#!/bin/bash

if ! yay -Q | grep udev-no | cut -d ' ' -f2 | grep -q 0.3.5; then
    target_dir="/tmp/yay/udev-notify-my"
    mkdir -pv "$target_dir"
    cp -vf pkgbuilds/udev-notify-PKGBUILD "$target_dir/PKGBUILD"
    (cd "$target_dir" && makepkg -si)
fi

if ! yay -Q | grep tailscale-receiver-git | cut -d ' ' -f2 | grep -q r26.fe5fd69; then
    target_dir="/tmp/yay/tailscale-receiver-git"
    mkdir -pv "$target_dir"
    cp -vf pkgbuilds/tailscale-receiver-PKGBUILD "$target_dir/PKGBUILD"
    (cd "$target_dir" && makepkg -si)
fi
