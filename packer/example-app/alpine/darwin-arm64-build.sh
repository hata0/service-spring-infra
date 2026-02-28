#!/bin/sh
set -eu

BASE_IMAGE="../../../large-contents/image/alpine-arm64.qcow2"
OUTPUT_IMAGE="../../../build/example-app/alpine-arm64.qcow2"
SETUP_SCRIPT="setup.sh"
COMMON_SETUP_SCRIPT="../setup.sh"
BIOS="/opt/homebrew/share/qemu/edk2-aarch64-code.fd"
KEY="../../../secrets/qemu"

SSH_PORT=2222

rm -f "${OUTPUT_IMAGE}"
cp "${BASE_IMAGE}" "${OUTPUT_IMAGE}"

qemu-system-aarch64 \
 -M virt,accel=hvf -cpu host -smp 2 -m 2G \
 -bios "${BIOS}" \
 -drive file="${OUTPUT_IMAGE}",if=virtio \
 -netdev user,id=net0,hostfwd=tcp::"${SSH_PORT}"-:22 \
 -device virtio-net-pci,netdev=net0 \
 -daemonize \
 -display none

echo "waiting ssh..."

until ssh -i "${KEY}" -p "${SSH_PORT}" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
  root@localhost "echo ok" >/dev/null 2>&1
do
  sleep 1
done

trap 'ssh -i "${KEY}" -p "${SSH_PORT}" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
  root@localhost poweroff >/dev/null 2>&1 || true' EXIT

ssh -i "${KEY}" -p "${SSH_PORT}" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
 root@localhost "sh -s" < "${SETUP_SCRIPT}"

ssh -i "${KEY}" -p "${SSH_PORT}" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
 root@localhost "sh -s" < "${COMMON_SETUP_SCRIPT}"
