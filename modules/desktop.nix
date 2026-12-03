
{
  pkgs,
  inputs,
  username,
  ...
}: {
  imports = [
    inputs.luciole.nixosModules.default
  ];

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

    package =
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;

    portalPackage =
      inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };

  # Display manager
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ username ];
  };

  services.displayManager.defaultSession = "hyprland-uwsm";

  # Noctalia
  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  # Luciole
  programs.luciole.enable = true;

  # XDG Portals
  xdg.portal = {
    enable = true;

    extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      pkgs.xdg-desktop-portal-gtk
    ];

    config = {
      common = {
        default = [ "gtk" ];
      };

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
