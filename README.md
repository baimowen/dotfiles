# 安装

## 手动安装

克隆仓库

```shell
git clone https://github.com/baimowen/dotfiles.git
cd dotfiles/
```

复制挂载声明

```shell
nixos-generate-config --root /mnt
cp /mnt/etc/nixos/hardware-configuration.nix ./nixos/host/
```

生成age密钥

```shell
mkdir -p ~/.config/sops/age
age-keygen -o ~/.config/sops/age/keys.txt
export SOPS_AGE_KEY_FILE="$XDG_CONFIG_HOME/sops/age/keys.txt"
```

进入sops临时shell并安装nixos

```shell
nix shell nixpkgs#sops
sops -d modules/programs/cli/sops-nix/secrets/password_hash.yaml  # 验证解密
nixos-install --root /mnt --flake ./nixos#nixos  # 安装
```