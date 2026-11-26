{
  pkgs,
  inputs,
  ...
}: {
  services.gvfs.enable = true;
  i18n.defaultLocale = "ru_RU.UTF-8";

  # Keyring
  services.gnome.gnome-keyring.enable = true;
  programs.seahorse.enable = true;
  security.pam.services.ly.enableGnomeKeyring = true;

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    package =
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage =
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };

  # Display manager
  services.displayManager.ly = {
    enable = true;
    settings = {
      # Внешний вид
      animation = "matrix"; # none, doom, matrix, colormix, gameoflife
      bigclock = "en";
      clock = "%H:%M";
      hide_borders = false;
      blank_box = true;
      box_title = "NixOS";
      text_in_center = true;
      asterisk = "*";

      # Удобство
      save = true;
      load = true;
      default_input = "password";
      clear_password = true;
      numlock = true;
      vi_mode = false;
      hide_key_hints = false;

      # Безопасность
      allow_empty_password = false;



    };
  };

  services.displayManager.defaultSession = "hyprland-uwsm";

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };


  xdg.portal = {
    enable = true;

    extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      pkgs.xdg-desktop-portal-gtk
    ];

    config.common = {
      default = [ "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [
        "luciole"
        "gtk"
      ];
    };
  };
}
