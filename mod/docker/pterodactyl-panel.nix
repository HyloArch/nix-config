{ ... }:
{
  imports = [
    ./docker.nix
  ];
  config = {
    networking.firewall.allowedTCPPorts = [ 834 ];
    virtualisation.oci-containers.containers.database = {
      image = "mariadb:11.4";
      environment = {
        MARIADB_RANDOM_ROOT_PASSWORD = "yes";
        MARIADB_DATABASE = "panel";
        MARIADB_USER = "pterodactyl";
      };
      environmentFiles = [
        "/etc/mariadb/.env"
      ];
      volumes = [
        "/srv/pterodactyl/database:/var/lib/mysql"
      ];
      networks = [
        "pterodactyl"
      ];
    };

    virtualisation.oci-containers.containers.cache = {
      image = "redis:7.4-alpine";
      cmd = [ "redis-server" "--appendonly" "yes" ];
      volumes = [
        "/srv/pterodactyl/redis:/data"
      ];
      networks = [
        "pterodactyl"
      ];
    };

    virtualisation.oci-containers.containers.panel = {
      image = "ghcr.io/pterodactyl/panel:latest";
      extraOptions = [
        "--stop-timeout=90"
      ];
      environmentFiles = [
        "/srv/pterodactyl/var/.env"
      ];
      ports = [
        "834:834"
      ];
      dependsOn = [
        "database"
        "cache"
      ];
      volumes = [
        "/srv/pterodactyl/var:/app/var"
        "/srv/pterodactyl/nginx:/etc/nginx/http.d"
        "/srv/pterodactyl/certs:/etc/letsencrypt"
        "/srv/pterodactyl/logs:/app/storage/logs"
        "/srv/pterodactyl/extensions:/app/extensions"
        "/srv/pterodactyl/extension-assets:/app/public/assets/extensions"
      ];
      networks = [
        "proxy"
        "pterodactyl"
      ];
    };
  };
}
