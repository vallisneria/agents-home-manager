{ config, lib, ... }:

let
  home = config.home.homeDirectory;
in
{
  home.activation.createDirectories =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      mkdir -p "${home}/Knowledge"
      mkdir -p "${home}/Workspace"
      mkdir -p "${home}/Archive"
      mkdir -p "${home}/Documents"
    '';
}
