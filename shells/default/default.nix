{ pkgs, ... }:
pkgs.mkShell {
  packages = with pkgs; [
    nixd
    nixfmt
    statix
    deadnix
  ];
}
