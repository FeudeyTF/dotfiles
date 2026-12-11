{
  pkgs,
  lib,
  inputs,
  ...
}:
let
  tvbuilder = pkgs.callPackage ../pkgs/tvbuilder { };

  quartus = pkgs.callPackage ../pkgs/quartus { };

  df = pkgs.dwarf-fortress-full.override {
    dfVersion = "0.47.05";
    enableIntro = false;
    enableFPS = true;
    enableSound = false;
    theme = null;
  };

  # vintagestory =
  #   inputs.vintagestory-nix.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs
  #     (old: {
  #       src = pkgs.fetchurl {
  #         url = "";
  #         hash = "sha256-OESqwFtV9zb83T/F+gzkH2wyP23TagbaerzXX0gR8zo=";
  #       };
  #     });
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
    ./modules/xembed-sni-proxy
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
    termshark
    corefonts
    bluetui
    discord
    ncmpcpp
    fsel
    simple-scan
    qview
    wmname
    (df.overrideAttrs (old: {
      passthru = old.passthru // {
        paths = map (
          p:
          if p.pname == "dwarf-fortress" then
            p.override {
              settings.init.PRINT_MODE = "STANDARD";
            }
          else
            p
        ) old.passthru.paths;
      };
    }))

    tvbuilder
    quartus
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

  xresources.properties = {
    "XTerm*faceName" = "Monospace";
    "XTerm*faceSize" = 12;
    "XTerm*vt100.translations" = ''
      #override \n\
      Ctrl <Key> plus: larger-vt-font() \n\
      Ctrl <Key> equal: larger-vt-font() \n\
      Ctrl <Key> minus: smaller-vt-font()
    '';
  };

  services.ssh-agent.enable = true;
  services.xembed-proxy.enable = true;
}
