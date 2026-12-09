#!/usr/bin/env sh
# dit moet als root gedraaid worden.
# Dit is om te voorkomen dat als er iets faalt dat de script door gaat.
set -euo 
set -x          # optioneel: debug (print elke command)


if [ -f "./venv/tmp/dummy.addon.efi" ]; then
    rm ./venv/tmp/dummy.addon.efi
fi
mkdir -p "./venv/tmp"
ukify build --output=./venv/tmp/dummy.addon.efi

KVER="7.2.12-200.fc44.x86_64"

# KERNEL_IMAGE="/usr/lib/modules/${KVER}"
KERNEL_IMAGE="./venv/usr/lib/modules/${KVER}/vmlinuz"

SRC_DIR="${KERNEL_IMAGE}.extra.optional.d"

# plaats de dummy in de locatie
mkdir -p "$SRC_DIR"
cp ./venv/tmp/dummy.addon.efi "$SRC_DIR/"

mkdir -p ./venv/etc/kernel

if [ -f "./venv/etc/kernel/uki-optional-addons" ]; then
    rm ./venv/etc/kernel/uki-optional-addons
fi

echo "dummy.addon.efi" >> ./venv/etc/kernel/uki-optional-addons
echo "ontbreekt.addon.efi" >> ./venv/etc/kernel/uki-optional-addons

export KERNEL_INSTALL_VERBOSE=1
export KERNEL_INSTALL_LAYOUT="uki"

./95-uki-optional-addons.install 

export KERNEL_INSTALL_BOOT_ROOT=./venv/boot/efi

export KERNEL_INSTALL_ENTRY_TOKEN=42c0fb1acfbd4bbc86ce44ea94d46a17

export KERNEL_IMAGE=./venv/usr/lib/modules/7.2.12-200.fc44.x86_64/vmlinuz

export LIST_FILE="./venv/etc/kernel/uki-optional-addons"

./95-uki-optional-addons.install add ${KVER} padding ${KERNEL_IMAGE}
