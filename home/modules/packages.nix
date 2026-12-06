{
  pkgs,
  inputs,
  ...
}: {
  home.packages = with pkgs; [
    impression
    qbittorrent
    obsidian
    zathura
    ayugram-desktop
    btop
    vesktop
    cava
    zed-editor
  ];
}
