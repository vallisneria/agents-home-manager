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
    ./rclone.nix
    ./uv.nix
    ./yt-dlp.nix
  ];
}
