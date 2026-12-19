{ ... }:

{
  imports = [
    ./alertmanager
    ./prometheus
    ./sfeed
    ./himalaya.nix
    ./khal.nix
    ./node-exporter.nix
    ./pimsync.nix
    ./uv.nix
  ];
}
