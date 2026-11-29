
{ config, lib, pkgs, username, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  networking.hostName = "nixos-desktop";

  # XPG SPECTRIX S40G
  fileSystems."/mnt/ssd" = {
    device = "/dev/disk/by-uuid/f99d4c34-e7f0-4bbf-934b-bc5d32f43b3c";
    fsType = "ext4";
    options = [
      "defaults"
      "noatime"
      "nofail"
      "x-systemd.device-timeout=5s"
    ];
  };

  # WD Blue 1TB
  fileSystems."/mnt/hdd" = {
    device = "/dev/disk/by-uuid/cf43c901-4a2a-43e1-9eb8-bd468f280354";
    fsType = "ext4";
    options = [
      "defaults"
      "noatime"
      "nofail"
      "x-systemd.device-timeout=5s"
    ];
  };

  system.stateVersion = "26.05";
}
