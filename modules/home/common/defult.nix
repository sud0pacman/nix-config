{ pkgs, ... }:
{
  config = {
    home = {
      packages = with pkgs; [
        vim
        fastfetch
      ];
    };
  };
}
