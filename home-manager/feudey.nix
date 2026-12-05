{
  pkgs,
  lib,
  inputs,
  ...
}:
let
  tvbuilder = pkgs.callPackage ../pkgs/tvbuilder { };

  quartus = pkgs.callPackage ../pkgs/quartus { };

  xembedsniproxy = pkgs.callPackage ../pkgs/xembed-sni-proxy { };
in
{
  imports = [
    inputs.nixvim.homeModules.nixvim
    inputs.votv.homeModules.votv
    ./bash.nix
    ./modules/cursor.nix
    ./modules/direnv.nix
    ./modules/github.nix
    ./modules/nh.nix
    ./modules/kitty.nix
    ./modules/starship.nix
    ./modules/hyprland
    ./modules/obs.nix
    ./modules/waybar
    ./modules/mpv.nix
    ./modules/nixvim
    ../modules/mc.nix
  ];

  home = {
    username = "feudey";
    homeDirectory = "/home/feudey";
    stateVersion = "26.05";
  };

  home.packages = with pkgs; [
    fastfetch
    gtk3
    telegram-desktop
    onlyoffice-desktopeditors
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.byond.packages.${pkgs.stdenv.hostPlatform.system}.default
    #inputs.votv.packages.${pkgs.stdenv.hostPlatform.system}.default
    termshark
    corefonts
    bluetui
    discord
    ncmpcpp
    fsel
    simple-scan
    qview
    wmname
    tvbuilder
    quartus
    xembedsniproxy

    # TODO: NO, GOD! PLEASE, NO!
    # kdePackages.plasma-workspace
  ];

  programs.votv = {
    enable = true;
    extraVariables = {
      __GLX_VENDOR_LIBRARY_NAME = "nvidia";
      VK_ICD_FILENAMES = "/run/opengl-driver/share/vulkan/icd.d/nvidia_icd.json";
      __NV_PRIME_RENDER_OFFLOAD = "1";
      __VK_LAYER_NV_optimus = "NVIDIA_only";
    };

    saveGamesPath = "/home/feudey/VotV/Saves";
    assetsPath = "/home/feudey/VotV/Assets";

    language = "ru";

    GameUserSettings = lib.recursiveUpdate inputs.votv.presets.graphics.medium {
      "/Script/Engine.GameUserSettings" = {
        Version = 2;
      };
    };

  };

  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "FeudeyTF";
        email = "yanmordanenko089@gmail.com";
      };

      init.defaultBranch = "master";

      pull.rebase = false;

      push.autoSetupRemote = true;

      url."git@github.com:".insteadOf = "https://github.com/";
    };
  };

  programs.ssh = {
    enable = true;

    enableDefaultConfig = false;

    settings = {
      "github.com" = {
        hostname = "github.com";
        user = "git";
        identityFile = "~/.ssh/id_ed25519";
        identitiesOnly = true;
      };
    };
  };

  services.ssh-agent.enable = true;
}
