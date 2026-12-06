{ pkgs, inputs, ... }:
let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [ inputs.spicetify-nix.homeManagerModules.spicetify ];

  programs.spicetify = {
    enable = true;

    enabledExtensions = with spicePkgs.extensions; [
      beautifulLyrics   # анимированная лирика
      fullAppDisplay    # полноэкранный режим с обложкой
      hidePodcasts      # убирает подкасты из интерфейса
      playlistIcons     # иконки плейлистов
    ];

    theme = spicePkgs.themes.defaultDynamic;
    colorScheme = "Dark-Base";
  };
}
