install alpine

```sh
qemu-img create -f qcow2 large-contents/image/alpine-arm64.qcow2 4G
qemu-system-aarch64 \
 -M virt,accel=hvf -cpu host -smp 2 -m 2G \
 -nographic \
 -bios /opt/homebrew/share/qemu/edk2-aarch64-code.fd  \
 -drive file=large-contents/image/alpine-arm64.qcow2,if=virtio \
 -cdrom large-contents/iso/alpine-standard-3.23.3-aarch64.iso
root
setup-alpine
```

answer prompt and stop

```txt
localhost
eth0
dhcp
manual network configuration: n
Root Password: password
UTC
proxy: none
ntp: chrony
apk mirror: 1
setup a user: no
ssh server: openssh
Allow root ssh login?: yes
Enter ssh key or URL for root (or 'none'): none
vda
sys
ok?: y
poweroff
```

test and setup

```sh
# run
qemu-system-aarch64 \
 -M virt,accel=hvf -cpu host -smp 2 -m 2G \
 -nographic \
 -bios /opt/homebrew/share/qemu/edk2-aarch64-code.fd \
 -drive file=large-contents/image/alpine-arm64.qcow2,if=virtio

# ssh
root
vi /etc/ssh/sshd_config
PubkeyAuthentication yes

# host side
ssh-keygen -t ed25519 -f secrets/qemu -N ""
cat secrets/qemu.pub

# ssh
mkdir /root/.ssh
vi /root/.ssh/authorized_keys

# stop
poweroff
```

test ssh

```sh
qemu-system-aarch64 \
 -M virt,accel=hvf -cpu host -smp 2 -m 2G \
 -bios /opt/homebrew/share/qemu/edk2-aarch64-code.fd \
 -drive file=large-contents/image/alpine-arm64.qcow2,if=virtio \
 -netdev user,id=net0,hostfwd=tcp::2222-:22 \
 -device virtio-net-pci,netdev=net0 \
 -nographic
ssh -i secrets/qemu -p 2222 -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
 root@localhost
poweroff
```

build

```sh
cd packer/example-app/alpine
sh darwin-arm64-build.sh 
cd ../../..
```

test

```sh
qemu-system-aarch64 \
 -M virt,accel=hvf -cpu host -smp 2 -m 2G \
 -nographic \
 -bios /opt/homebrew/share/qemu/edk2-aarch64-code.fd \
 -drive file=build/example-app/alpine-arm64.qcow2,if=virtio
```
