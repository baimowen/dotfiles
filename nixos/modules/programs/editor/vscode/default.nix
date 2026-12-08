{ pkgs, ... }:

{
  programs.vscode.enable = true;
  programs.vscode.package = pkgs.vscode;
  programs.vscode.extensions = pkgs.vscode-extensions; [
    # ui
    ms-ceintl.vscode-language-pack-zh-hans
    catppuccin.catppuccin-vsc
    catppuccin.catppuccin-vsc-icons

    # lsp
    zainchen.json
    redhat.vscode-yaml
    tamasfe.even-better-toml
    yzhang.markdown-all-in-one
    github.vscode-github-actions
    bbenoist.nix
    ms-python.python
    docker.docker
    ms-vscode.cmake-tools
    hashicorp.terraform
    shopify.ruby-lsp

    # tools
    vscodevim.vim
    eamodio.gitlens
    mhutchie.git-graph
    donjayamanne.githistory
    bierner.github-markdown-preview
    yy0931.vscode-sqlite3-editor
    ms-vscode-remote.remote-ssh
    ms-vscode-remote.remote-containers
  ];
}