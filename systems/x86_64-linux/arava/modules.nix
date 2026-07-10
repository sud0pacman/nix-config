{
  inputs,
  config,
  pkgs,
  lib,
  system,
  ...
}: {
  services.gnome.games.enable = true;
  modules.gaming.aagl = true;
  modules.shell.colors = true;
  modules.shell.rusted-tools = true;
  modules.shell.starship = true;
  modules.gnome.gsconnect.enable = true;
  modules.gaming.steam = true;
}
