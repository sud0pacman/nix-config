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

      "github.com" = {
        Hostname = "github.com";
        User = "git";
        IdentityFile = "/home/muhammad/.ssh/id_ed25519";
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
