{ inputs, ... }:
{
  imports = [
    inputs.minegrub-theme.nixosModules.default
  ];

  boot.loader = {
    grub = {
      enable = true;
      efiSupport = true;
      backgroundColor = null;
      devices = [ "nodev" ];

      minegrub-theme = {
        enable = true;
        splash = "100% Flakes!";
        background = "background_options/1.8  - [Classic Minecraft].png";
        boot-options-count = 4;
      };
    };
  };

  boot.kernel.sysctl = {
    "net.ipv4.ip_default_ttl" = 65;
    "net.ipv6.conf.all.hop_limit" = 65;
    "net.ipv6.conf.default.hop_limit" = 65;
  };

  boot.loader.efi = {
    canTouchEfiVariables = true;
    efiSysMountPoint = "/boot/efi";
  };
}
