{
  pkgs,
  config,
  ...
}: {
  programs.zsh = {
    enable = true;
    autocd = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 10000;
      save = 10000;
      path = "${config.home.homeDirectory}/.zsh_history";
      ignoreAllDups = true; # без дублей во всей истории, а не только подряд
      ignoreSpace = true; # команды с пробелом в начале не пишутся
      share = true;
    };

    shellAliases = {
      nv = "nvim";
      mz = "zellij attach -c main";
      mpv = "noglob mpv";
      cat = "bat -pp";
      df = "dysk";
      ltt = "eza --tree --icons=auto";
      rebuild = "nh os switch";
      update = "nh os switch --update";
      build = "nh os build";
    };

    initContent = ''
      livefetch() {
          tput civis
          trap 'tput cnorm; exit' INT TERM
          trap 'clear' WINCH
          while true; do
              tput cup 0 0
              fastfetch
              sleep "''${1:-1}"
          done
      }
    '';
  };

  home.sessionVariables = {
    MANPAGER = "sh -c 'col -bx | bat -l man -p'";
  };

  home.sessionPath = [
    "$HOME/my_scripts"
    "$HOME/.local/bin"
  ];

  # eza сам создаёт алиасы ls/ll/la/lt
  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    icons = "auto";
    git = true;
  };

  programs.bat.enable = true;
  programs.zellij.enable = true;
  programs.fd.enable = true;

  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    shellWrapperName = "y"; # cd в папку при выходе, команда y
  };

  programs.ripgrep = {
    enable = true;
    arguments = [
      "--smart-case"      # регистр игнорируется, пока в запросе нет заглавных
      "--hidden"          # искать и в скрытых файлах
      "--glob=!.git"      # но не лезть в .git
    ];
  };
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  # skim (sk) - аналог fzf на Rust: Ctrl-T, Alt-C, Ctrl-R
  programs.skim = {
    enable = true;
    enableZshIntegration = true;
    defaultCommand = "fd --hidden --follow --exclude .git";
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  home.packages = with pkgs; [
    dua # интерактивный анализатор диска, замена gdu
    dysk # замена duf и df
  ];
}
