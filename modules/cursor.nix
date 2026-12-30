
{ config, lib, pkgs, ... }:

{
  options.my.cursor = {
    name = lib.mkOption {
      type = lib.types.str;
      default = "BreezeX-RosePine-Linux";
    };

    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.rose-pine-cursor;
    };

    size = lib.mkOption {
      type = lib.types.int;
      default = 24;
    };
  };

  config = {
    environment.systemPackages = [
      config.my.cursor.package
    ];

    xdg.icons.fallbackCursorThemes = [
      config.my.cursor.name
    ];
  };
}
