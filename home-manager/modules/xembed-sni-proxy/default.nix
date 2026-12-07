{
  pkgs,
  config,
  lib,
  ...
}:

let
  xembed-sni-proxy = pkgs.callPackage ../../../pkgs/xembed-sni-proxy { };

  cfg = config.services.xembed-proxy;
in
{

  options.services.xembed-proxy = {
    enable = lib.mkEnableOption "xembed-sni-proxy";
  };

  config = lib.mkIf cfg.enable {
    systemd.user.services.xembedsniproxy = {
      Unit = {
        Description = "XEmbed system tray icons";
        PartOf = [ "graphical-session.target" ];
      };

      Service = {
        Type = "simple";
        ExecStart = "${xembed-sni-proxy}/bin/xembedsniproxy";
        Restart = "always";
        RestartSec = 5;
      };

      Install.WantedBy = [ "graphical-session.target" ];
    };
  };
}
