#!/bin/sh
set -eu

## Get latest version
NVIDIA_DRIVER_VERSION=$(curl --silent https://download.nvidia.com/XFree86/Linux-x86_64/index.html | grep -o href=\'.*/\' | sed -e "s/href='//g" | sed -e "s|/'||g" | sort -n | awk 'END{print}')
read -r -n 1 -p "The latest version of the NVIDIA driver for Linux is ${NVIDIA_DRIVER_VERSION}. Check hashes? [Y/n] " CHECK_HASHES && echo

case "$CHECK_HASHES" in
    [yY])
        ## Hash Output
        printf "version = \"${NVIDIA_DRIVER_VERSION}\";\n"
        nix --extra-experimental-features nix-command store prefetch-file --hash-type sha256 --quiet --json https://download.nvidia.com/XFree86/Linux-x86_64/${NVIDIA_DRIVER_VERSION}/NVIDIA-Linux-x86_64-${NVIDIA_DRIVER_VERSION}.run | jq -r .hash | xargs printf "sha256_64bit = \"%s\";\n"
        nix --extra-experimental-features nix-command store prefetch-file --hash-type sha256 --quiet --json https://download.nvidia.com/XFree86/Linux-aarch64/${NVIDIA_DRIVER_VERSION}/NVIDIA-Linux-aarch64-${NVIDIA_DRIVER_VERSION}.run | jq -r .hash | xargs printf "sha256_aarch64 = \"%s\";\n"
        nix --extra-experimental-features nix-command store prefetch-file --hash-type sha256 --quiet --json --unpack https://github.com/NVIDIA/open-gpu-kernel-modules/archive/refs/tags/${NVIDIA_DRIVER_VERSION}.tar.gz | jq -r .hash | xargs printf "openSha256 = \"%s\";\n"
        nix --extra-experimental-features nix-command store prefetch-file --hash-type sha256 --quiet --json --unpack https://github.com/NVIDIA/nvidia-settings/archive/refs/tags/${NVIDIA_DRIVER_VERSION}.tar.gz | jq -r .hash | xargs printf "settingsSha256 = \"%s\";\n"
        nix --extra-experimental-features nix-command store prefetch-file --hash-type sha256 --quiet --json --unpack https://github.com/NVIDIA/nvidia-persistenced/archive/refs/tags/${NVIDIA_DRIVER_VERSION}.tar.gz | jq -r .hash | xargs printf "persistencedSha256 = \"%s\";\n"
        ;;
esac
