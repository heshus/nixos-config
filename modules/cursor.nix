{ config, lib, pkgs, ... }:

let
  cursor = config.my.cursor;
in {

  options.my.cursor = {
    # XCursor: GTK, XWayland, fallback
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

    # Hyprcursor: тот же дизайн, нативный формат для Hyprland
    hypr = {
      name = lib.mkOption {
        type = lib.types.str;
        default = "rose-pine-hyprcursor";
      };

      package = lib.mkOption {
        type = lib.types.package;
        default = pkgs.rose-pine-hyprcursor;
      };
    };
  };

  config = {
    environment.systemPackages = [
      cursor.package
      cursor.hypr.package
    ];

    xdg.icons.fallbackCursorThemes = [ cursor.name ];
  };
}
