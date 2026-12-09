
{lib, ...}: {
  networking.networkmanager.enable = true;

  programs.amnezia-vpn.enable = true;

  time.timeZone = "Europe/Moscow";

  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;


  networking.nameservers = ["1.1.1.1" "8.8.8.8"];

  programs.kdeconnect.enable = true;

  programs.localsend = {
    enable = true;
    openFirewall = true;
  };


}
