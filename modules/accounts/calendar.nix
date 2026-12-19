{ config, personal, ... }:

{
  accounts.calendar = {
    basePath = "${config.xdg.dataHome}/calendar";

    accounts.icloud = {
      remote = {
        type = "caldav";
        url = "https://caldav.icloud.com/";
        userName = personal.icloudEmail;
        passwordCommand = [
          "/usr/bin/security"
          "find-generic-password"
          "-a" "hermes"
          "-s" "icloud-calendar-password"
          "-w"
        ];
      };
    };
  };
}
