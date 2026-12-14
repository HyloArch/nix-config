{ ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.firewall = {
    allowedTCPPorts = [
      8493
      8080
    ];
  };

  system.stateVersion = "26.11";
}
