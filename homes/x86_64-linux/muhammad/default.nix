{
  pkgs,
  ...
}:
{
  home = {
    stateVersion = "26.11";
    username = "muhammad";
  };

  home.packages = with pkgs; [
    zed-editor
  ];

  programs.home-manager.enable = true;

  # xdg.configFile."mimeapps.list".force = true;
}