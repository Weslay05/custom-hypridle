{ self, config, lib, pkgs, ... }:

let
  cfg = config.programs.custom-hypridle;
in {
  options.programs.custom-hypridle = {
    enable = lib.mkEnableOption "Auto Hypridle Starter";

    package = lib.mkOption {
      type = lib.types.package;
      #default = cfg.package;
      description = "Package for Auto Hypridle Starter.";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [
      cfg.package
    ];

    programs.home-manager.enable = true;

    systemd.user.services.hypridle = {
      Unit = {
        Description = "Auto Hypridle Starter";
        PartOf = [ "graphical-session.target" ];
        After = [ "graphical-session.target" ];
      };
      Service = {
        ExecStart = "${cfg.package}/bin/hypridle";
        Restart = "on-failure";
      };
      Install.WantedBy = [ "graphical-session.target" ];
    };

  };
}
