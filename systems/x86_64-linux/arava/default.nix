# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).
{
  config,
  pkgs,
  ...
}:
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware.nix
    ./modules.nix
    ./cloudflared
  ];

  # Define your hostname.
  networking.hostName = "arava";

  # Select internationalisation properties.
  modules.xinux.language = "uz_UZ.UTF-8";

  # Set the keyboard layout.
  services.xserver.xkb = {
    layout = "uz";
    variant = "latin";
  };
  console.useXkbConfig = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."muhammad" = {
    isNormalUser = true;
    description = "muhammad";
    extraGroups = [
      "wheel"
      "networkmanager"
      "dialout"
    ];
  };

  # Allow unfree packages
  environment.sessionVariables.NIXPKGS_ALLOW_UNFREE = "1";

  # List packages installed in system profile.
  environment.systemPackages = with pkgs; [
    libreoffice
    telegram-desktop
    android-studio
    vscode
    bazaar
    resources

    # fonts
    iosevka
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    cloudflared

    # cli tools
    fastfetch
    tree
    element-desktop
  ];

  system.stateVersion = "26.11";

  programs.nix-data = {
    enable = true;
    systemconfig = "/home/muhammad/dev/conf/systems/x86_64-linux/arava/default.nix";
    flake = "/home/muhammad/dev/conf/flake.nix";
    flakearg = "arava";
  };
}
