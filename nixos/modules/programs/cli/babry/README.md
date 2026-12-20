查看模块实际应用的包：

```shell
nix eval .#nixosConfigurations.nixos.config.programs.babry.package.buildInputs \
  --apply 'xs: map (x: x.name or "unknown") xs'
```

查看 overlay 是否作用于 pkgs.babry

```shell
nix eval .#nixosConfigurations.nixos.pkgs.babry.buildInputs \
  --apply 'xs: map (x: x.name or "unknown") xs'
```
