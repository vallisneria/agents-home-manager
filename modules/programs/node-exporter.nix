{ pkgs, lib, config, ... }:

{
  home.packages = [
    pkgs.prometheus-node-exporter
  ];

  launchd.agents.node-exporter = {
    enable = true;

    config = {
      ProgramArguments = [
        (lib.getExe pkgs.prometheus-node-exporter)
        "--web.listen-address=127.0.0.1:9100"
      ];

      RunAtLoad = true;
      KeepAlive = true;
      ThrottleInterval = 30;

      EnvironmentVariables = {
        XDG_CONFIG_HOME = config.xdg.configHome;
      };
    };
  };
}
