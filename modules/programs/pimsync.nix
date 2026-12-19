{ config, lib, ... }:

{
  programs.pimsync.enable = true;

  accounts.calendar.accounts.icloud.pimsync = {
    enable = true;
    extraPairDirectives = [
      { name = "collections"; params = [ "all" ]; }
    ];
  };

  launchd.agents.pimsync = {
    enable = true;

    config = {
      ProgramArguments = [
        (lib.getExe config.programs.pimsync.package)
        "daemon"
      ];

      RunAtLoad = true;
      KeepAlive = true;

      EnvironmentVariables = {
        XDG_CONFIG_HOME = config.xdg.configHome;
      };
    };
  };
}
