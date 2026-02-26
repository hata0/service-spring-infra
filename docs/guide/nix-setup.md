Nix をインストール

```sh
sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install)
nix --version
```

Flakes 有効化のため、`sudo vi /etc/nix/nix.conf` で追記

```txt
experimental-features = nix-command flakes
```

environment.systemPackagesの代替として、home-manager をインストール

```sh
nix run home-manager/release-25.11 -- init --switch
```
