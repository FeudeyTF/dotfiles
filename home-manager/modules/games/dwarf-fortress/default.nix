{
  pkgs,
  lib,
  config,
  ...
}:
let

  package = pkgs.dwarf-fortress-full.override {
    dfVersion = "0.47.05";
    enableIntro = false;
    enableFPS = true;
    enableSound = false;
    theme = null;
  };

  cfg = config.programs.dwarf-fortress;
in
{
  options.programs.dwarf-fortress = {
    enable = lib.mkEnableOption "Dwarf Fortress";

    settings = lib.mkOption {
      type = lib.types.nullOr lib.types.attrs;
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [
      (package.overrideAttrs (old: {
        passthru = old.passthru // {
          paths = map (
            p:
            if p.pname == "dwarf-fortress" then
              p.override {
                settings = cfg.settings;
              }
            else
              p
          ) old.passthru.paths;
        };
      }))

    ];
  };
}
