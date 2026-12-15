{ ... }:
{
  imports = [
    ./docker.nix
  ];
  config = {
    virtualisation.oci-containers.containers.cloudflare-ddns = {
      image = "timothyjmiller/cloudflare-ddns:latest";
      extraOptions = [
        "--security-opt=no-new-privileges"
        "--network=host"
      ];
      environment = {
        PUID = "1000";
        PGID = "1000";
      };
      volumes = [
        "/etc/cloudflare-ddns/config.json:/config.json"
      ];
    };
  };
}
