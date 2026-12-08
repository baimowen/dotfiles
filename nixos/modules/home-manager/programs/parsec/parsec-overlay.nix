final: prev: {
  parsec-bin = prev.parsec-bin.overrideAttrs (oldAttrs: {
    # 在安装后阶段，用包装脚本替换原有的 parsecd
    postInstall = (oldAttrs.postInstall or "") + ''
      mv $out/bin/parsecd $out/bin/.parsecd-wrapped
      cat > $out/bin/parsecd <<'EOF'
      #!/bin/sh
      .parsecd-wrapped "$@" &
      disown
      PID=$!
      ${final.xdotool}/bin/xdotool search --sync --all --pid $PID --name '.*' \
        set_window --classname "parsecd" set_window --class "parsecd"
      EOF
      chmod +x $out/bin/parsecd
    '';
  });
}