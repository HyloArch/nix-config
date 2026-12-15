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
        "--label=traefik.http.routers.traefik.rule=Host(`traefik.\${DOMAIN}`)"
        "--label=traefik.http.middlewares.traefik-auth.basicauth.users=\${TRAEFIK_DASHBOARD_CREDENTIALS}"
        "--label=traefik.http.routers.traefik-secure.rule=Host(`traefik.\${DOMAIN}`)"
        "--label=traefik.http.routers.traefik-secure.tls.domains[0].main=\${DOMAIN}"
        "--label=traefik.http.routers.traefik-secure.tls.domains[0].sans=*.\${DOMAIN}"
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
      labels = {
        "traefik.enable" = "true";
        "traefik.http.routers.traefik.entrypoints" = "http";
        "traefik.http.middlewares.traefik-https-redirect.redirectscheme.scheme" = "https";
        "traefik.http.middlewares.sslheader.headers.customrequestheaders.X-Forwarded-Proto" = "https";
        "traefik.http.routers.traefik.middlewares" = "traefik-https-redirect";
        "traefik.http.routers.traefik-secure.entrypoints" = "https";
        "traefik.http.routers.traefik-secure.middlewares" = "traefik-auth";
        "traefik.http.routers.traefik-secure.tls" = "true";
        "traefik.http.routers.traefik-secure.tls.certresolver" = "cloudflare";
        "traefik.http.routers.traefik-secure.service" = "api@internal";
      };
    };
  };
}
