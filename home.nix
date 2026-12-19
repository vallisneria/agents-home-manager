{ ... }:

{
  imports = [
    ./modules/accounts
    ./modules/programs
    ./modules/skills
    ./modules/directories.nix
  ];

  home.username = "hermes";
  home.homeDirectory = "/Users/hermes";

  # Preserve Home Manager's compatibility defaults across routine updates.
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
