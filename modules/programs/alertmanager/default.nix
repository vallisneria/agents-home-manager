{ config, lib, pkgs, ... }:

let
  configPath = "alertmanager/alertmanager.yaml";
  configFullPath = "${config.xdg.configHome}/${configPath}";
in
{
  home.packages = [
    pkgs.prometheus-alertmanager
  ];

  xdg.configFile.${configPath}.source = ./alertmanager.yaml;

  launchd.agents.alertmanager = {
    enable = true;

    config = {
      ProgramArguments = [
        (lib.getExe pkgs.prometheus-alertmanager)
        "--config.file=${configFullPath}"
        "--web.listen-address=127.0.0.1:9093"
        "--cluster.listen-address="
        "--storage.path=${config.xdg.dataHome}/metrics/alertmanager"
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
