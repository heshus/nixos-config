
{
  pkgs,
  username,
  ...
}: {
  services.gvfs.enable = true;

  i18n.defaultLocale = "ru_RU.UTF-8";

  # Keyring
  services.gnome.gnome-keyring.enable = true;
  programs.seahorse.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  # Hyprland
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };


  # Display manager
  services.displayManager = {
    noctalia-greeter = {
      enable = true;
      passwordlessSyncUsers = [ username ];
    };

    defaultSession = "hyprland-uwsm";
  };

  # Noctalia
  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  # XDG Portals
  xdg.portal = {
    enable = true;

    extraPortals = [
      pkgs.luciole
      pkgs.xdg-desktop-portal-gtk
    ];

    config = {
      common.default = [ "gtk" ];

      hyprland = {
        default = [ "hyprland" ];

        "org.freedesktop.impl.portal.FileChooser" = [
          "luciole"
          "gtk"
        ];
      };
    };
  };
}
