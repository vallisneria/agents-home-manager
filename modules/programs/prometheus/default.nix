{ config, lib, pkgs, ... }:

let
  configPath = "prometheus/prometheus.yaml";
  configFullPath = "${config.xdg.configHome}/${configPath}";
in
{
  home.packages = [
    pkgs.prometheus
  ];

  xdg.configFile.${configPath}.source = ./prometheus.yaml;

  launchd.agents.prometheus = {
    enable = true;

    config = {
      ProgramArguments = [
        (lib.getExe pkgs.prometheus)
        "--config.file=${configFullPath}"
        "--web.listen-address=127.0.0.1:9090"
        "--storage.tsdb.path=${config.xdg.dataHome}/metrics/tsdb"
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
