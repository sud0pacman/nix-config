{
  inputs,
  config,
  ...
}:
let
  # sopsFile = ../../../../secrets.yaml;
  # creds = builtins.readFile config.sops.secrets.cloudflared-creds.path;
  creds = /home/muhammad/.cloudflared/9b701aff-7730-4a5a-88a6-248d5ccc55d8.json;
in
{
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      Protocol = 2;
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      AllowUsers = [ "muhammad" ];
      MaxAuthTries = 3;
      UsePAM = true;
      PermitRootLogin = "no";
    };
  };

  networking.firewall.allowedTCPPorts = [ 22 ];

  users.users.muhammad = {
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIsTQKlaabTbeERlBMC8gDfeM9tAY69EeazZx2/bSm77 mukhammad.kammoliddin@gmail.com" # arava
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIC2XIqQNVhEGxJzPPrevfU8+7xl9/pKtOiMR+a3ZbgUO mukhammad.kammoliddin@gmail.com" # laptop
    ];
  };

  # sops = {
  #   age.keyFile = "/home/muhammad/.config/sops/age/keys.txt";
  #   defaultSopsFile = sopsFile;

  #   secrets."cloudflared-creds" = {
  #     owner = "muhammad";
  #     group = "users";
  #     mode = "0400";
  #   };
  # };

  services.cloudflared = {
    enable = true;
    tunnels = {
      # tunnelcha
      "9b701aff-7730-4a5a-88a6-248d5ccc55d8" = {
        credentialsFile = creds;
        ingress = {
          "kerakda.tunnelcha.uz" = "ssh://localhost:22";
        };

        default = "http_status:404";
      };
    };
  };
}
