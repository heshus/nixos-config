{pkgs, ...}: {
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    gamescopeSession.enable = true;
  };

  hardware.steam-hardware.enable = true;
  hardware.xpadneo.enable = true;

  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  environment.systemPackages = with pkgs; [
    heroic
    prismlauncher
    # Wine utilities
    winetricks
    cabextract

    # Gaming utilities
    mangohud
    gamescope

    # Vulkan diagnostics
    vulkan-tools
  ];
}
