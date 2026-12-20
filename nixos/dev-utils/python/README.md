# USAGE

environment:

```shell
nix flake lock
nix develop --no-pure-eval
exit
devenv inputs add nixpkgs-python github:cachix/nixpkgs-python
devenv allow
```

virtual environment

1. cd python/
2. mk stru
3. uv init && uv venv / uv sync --all-group
4. enjoy
