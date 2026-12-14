{ ... }:
{
  imports = [
    ./docker.nix
  ];
  config = {
    virtualisation.oci-containers.containers.cloudflared = {
      image = "cloudflare/cloudflared";
      cmd = [ "tunnel" "run" ];
      networks = [
        "proxy"
      ];
      environmentFiles = [
        "/etc/cloudflared/.env"
      ];
    };
  };
}
