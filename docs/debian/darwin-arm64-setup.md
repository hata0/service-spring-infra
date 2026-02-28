install debian

```sh
qemu-img create -f qcow2 large-contents/image/debian-arm64.qcow2 4G
qemu-system-aarch64 \
 -M virt,accel=hvf -cpu host -smp 2 -m 2G \
 -nographic \
 -bios /opt/homebrew/share/qemu/edk2-aarch64-code.fd  \
 -drive file=large-contents/image/debian-arm64.qcow2,if=virtio \
 -cdrom large-contents/iso/debian-13.3.0-arm64-netinst.iso
```

answer prompt

```txt
Install
English
American English
...
```

test and setup

```sh
# run
qemu-system-aarch64 \
 -M virt,accel=hvf -cpu host -smp 2 -m 2G \
 -nographic \
 -bios /opt/homebrew/share/qemu/edk2-aarch64-code.fd \
 -drive file=large-contents/image/debian-arm64.qcow2,if=virtio

# check
hostname
ip a show
ping -c 2 google.com
timedatectl
systemctl status systemd-timesyncd
systemctl status ssh
cat /etc/passwd | grep -v "nologin"
lsblk
dpkg -l | grep openssh

# fix default config
timedatectl set-timezone UTC
timedatectl
deluser user
rm -r /home/user
cat /etc/passwd | grep -v "nologin"

# install vim
apt update
apt install vim

# ssh
vi /etc/ssh/sshd_config
PermitRootLogin yes
PubkeyAuthentication yes

# host side
ssh-keygen -t ed25519 -f secrets/qemu -N ""
cat secrets/qemu.pub

# ssh
vi /root/.ssh/authorized_keys

# stop
poweroff
```

test ssh

```sh
qemu-system-aarch64 \
 -M virt,accel=hvf -cpu host -smp 2 -m 2G \
 -bios /opt/homebrew/share/qemu/edk2-aarch64-code.fd \
 -drive file=large-contents/image/debian-arm64.qcow2,if=virtio \
 -netdev user,id=net0,hostfwd=tcp::2222-:22 \
 -device virtio-net-pci,netdev=net0 \
 -nographic
ssh -i secrets/qemu -p 2222 -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
 root@localhost
poweroff
```

build

```sh
cd packer/example-app/debian
sh darwin-arm64-build.sh
cd ../../..
```

test

```sh
qemu-system-aarch64 \
 -M virt,accel=hvf -cpu host -smp 2 -m 2G \
 -nographic \
 -bios /opt/homebrew/share/qemu/edk2-aarch64-code.fd \
 -drive file=build/example-app/debian-arm64.qcow2,if=virtio
```
