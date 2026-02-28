alpine

```sh
cd packer/example-app/alpine
sh darwin-arm64-build.sh
cd ../../..

qemu-system-aarch64 \
 -M virt,accel=hvf -cpu host -smp 2 -m 2G \
 -nographic \
 -bios /opt/homebrew/share/qemu/edk2-aarch64-code.fd \
 -drive file=build/example-app/alpine-arm64.qcow2,if=virtio
```

debian

```sh
cd packer/example-app/debian
sh darwin-arm64-build.sh
cd ../../..

qemu-system-aarch64 \
 -M virt,accel=hvf -cpu host -smp 2 -m 2G \
 -nographic \
 -bios /opt/homebrew/share/qemu/edk2-aarch64-code.fd \
 -drive file=build/example-app/debian-arm64.qcow2,if=virtio
```
