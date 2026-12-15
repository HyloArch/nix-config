{ getModule, ... }:
{
  system = "x86_64-linux";
  modules = [
    (getModule /ssh.nix)
    (getModule /wings.nix)
    (getModule /docker/traefik.nix)
    (getModule /docker/cloudflared.nix)
    (getModule /docker/cloudflare-ddns.nix)
    (getModule /docker/crowdsec.nix)
    (getModule /docker/pterodactyl-panel.nix)
  ];
  users.hyloarch = {
    homeDirectory = "/home/hyloarch";
    homeModules = [
      (getModule /home-manager/neovim.nix)
    ];
  };
}
