{ self, config, lib, pkgs, ... }:

let
  cfg = config.services.custom-hypridle;
in {
  options.services.custom-hypridle = {
    enable = lib.mkEnableOption "Auto Hypridle Starter";

    package = lib.mkOption {
      type = lib.types.package;
      #default = cfg.package;
      description = "Package for Auto Hypridle Starter.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      cfg.package
    ];

    systemd.user.services.hypridle = {
      description = "Custom Hypridle";
    
      wantedBy = [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
    
      serviceConfig = {
        ExecStart = "${cfg.package}/bin/hypridle";
        Restart = "on-failure";
      };
    };

  };
}
