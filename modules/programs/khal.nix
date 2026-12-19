{ ... }:

{
  programs.khal.enable = true;

  accounts.calendar.accounts = {
    icloud.khal = {
      enable = true;
      type = "discover";
    };
  };
}
