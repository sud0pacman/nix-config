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

  programs.ssh = {
    enable = true;
    settings = {
      "kerakda.tunnelcha.uz" = {
        Hostname = "kerakda.tunnelcha.uz";
        User = "muhammad";
        ProxyCommand = "cloudflared access ssh --hostname %h";
      };
    };
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableZshIntegration = true;
  };

  programs.zsh.enable = true;
}
  # xdg.configFile."mimeapps.list".force = true