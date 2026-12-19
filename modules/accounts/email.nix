{ personal, lib, ... }:

{
  accounts.email = {
    accounts.icloud = {
      primary = true;
      address = personal.icloudEmail;
      userName = lib.removeSuffix "@icloud.com" personal.icloudEmail;

      imap = {
        host = "imap.mail.me.com";
        port = 993;
        tls.enable = true;
        authentication = "login";
      };

      smtp = null;

      passwordCommand = [
        "/usr/bin/security"
        "find-generic-password"
        "-a" "hermes"
        "-s" "icloud-email-password"
        "-w"
      ];
    };
  };

}
