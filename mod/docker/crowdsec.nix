{ ... }:
{
  imports = [
    "./docker.nix"
  ];
  config = {
    virtualisation.oci-containers.containers.crowdsec = {
      image = "crowdsecurity/crowdsec:latest";
      extraOptions = [
        "--security-opt=no-new-privileges"
      ];
      environment = {
        GID =  "\${GID-1000}";
        COLLECTIONS =  "crowdsecurity/linux crowdsecurity/traefik";
      };
      volumes = [
        "/etc/crowdsec/acquis.yaml:/etc/crowdsec/acquis.yaml"
        "/etc/crowdsec/db:/var/lib/crowdsec/data/"
        "/etc/crowdsec/config:/etc/crowdsec/"
        "/etc/traefik/logs:/var/log/traefik/:ro"
      ];
      networks = [
        "proxy"
      ];
    };
    virtualisation.oci-containers.containers.bouncer-traefik = {
      image = "docker.io/fbonalair/traefik-crowdsec-bouncer:latest";
      extraOptions = [
        "--security-opt=no-new-privileges"
      ];
      environment = {
        CROWDSEC_BOUNCER_API_KEY = "eC2AqiLxPg0NCtzqonE4FJhvSnUvJkwJdhYn77tX7FY";
        CROWDSEC_AGENT_HOST = "crowdsec:8080";
      };
      environmentFiles = [
        "/etc/traefik/.env"
      ];
      networks = [
        "proxy"
      ];
      dependsOn = [
        "crowdsec"
      ];
    };
  };
}
