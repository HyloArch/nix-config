{ getModule, ... }:
{
  system = "x86_64-linux";
  modules = [
    (getModule /ssh.nix)
  ];
  users.hyloarch = {
    homeDirectory = "/home/hyloarch";
    homeModules = [
      (getModule /home-manager/neovim.nix)
    ];
  };
}
