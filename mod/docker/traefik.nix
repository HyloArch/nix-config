{ ... }:
{
  imports = [
    ./docker.nix
  ];
  config = {
    networking.firewall.allowedTCPPorts = [ 80 443 ];
    virtualisation.oci-containers.containers.traefik = {
      image = "traefik:latest";
      extraOptions = [
        "--security-opt=no-new-privileges"
        "--label-file=/etc/traefik/labels.txt"
      ];
      environmentFiles = [
        "/etc/traefik/.env"
      ];
      environment = {
        CLOUDFLARE_DNS_API_TOKEN_FILE = "/run/secrets/cf-token";
      };
      networks = [
        "proxy"
      ];
      ports = [
        "80:80"
        "443:443"
      ];
      volumes = [
        "/etc/localtime:/etc/localtime:ro"
        "/var/run/docker.sock:/var/run/docker.sock:ro"
        "/etc/traefik/cf-token:/run/secrets/cf-token"
        "/etc/traefik/traefik.yaml:/traefik.yaml:ro"
        "/etc/traefik/acme.json:/acme.json"
        "/etc/traefik/config.yaml:/config.yaml:ro"
        "/etc/traefik/logs:/var/log/traefik"
      ];
    };
  };
}
