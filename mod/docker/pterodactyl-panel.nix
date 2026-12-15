{ ... }:
{
  imports = [
    ./docker.nix
    ./mariadb.nix
    ./redis.nix
  ];
  config = {
    virtualisation.oci-containers.containers.mariadb = {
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
    };

    virtualisation.oci-containers.containers.redis = {
      image = "redis:7.4-alpine";
      cmd = [ "redis-server" "--appendonly" "yes" ];
      volumes = [
        "/srv/pterodactyl/redis:/data"
      ];
    };

    virtualisation.oci-containers.containers.panel = {
      image = "ghcr.io/pterodactyl/panel:latest";
      extraOptions = [
        "--stop-timeout=90"
      ];
      environmentFiles = [
        "/etc/pterodactyl-panel/.env"
      ];
      ports = [
        "834:834"
      ];
      dependsOn = [
        "mariadb"
        "redis"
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
      ];
    };
  };
}
