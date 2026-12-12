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
    cava
    zed-editor
    jq
    inputs.serein.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
