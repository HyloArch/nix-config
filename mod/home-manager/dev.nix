{ pkgs, ... }:
{
  home.packages = with pkgs; [
    python314
    uv
    rustc
    cargo
    bun
    podman
    maven
    go
  ];
}
