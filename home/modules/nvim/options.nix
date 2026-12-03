{ ... }:
{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    globals = {
      mapleader = " ";
      maplocalleader = " ";
    };

    opts = {
      number = true;
      relativenumber = true;
      cursorline = true;
      signcolumn = "yes";
      termguicolors = true;

      scrolloff = 8;
      sidescrolloff = 8;
      showmode = false;

      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      softtabstop = 2;
      smartindent = true;

      ignorecase = true;
      smartcase = true;
      hlsearch = true;
      incsearch = true;

      splitbelow = true;
      splitright = true;

      completeopt = [ "menu" "menuone" "noselect" ];

      undofile = true;
      updatetime = 250;
      timeoutlen = 400;
      clipboard = "unnamedplus";

      foldmethod = "expr";
      foldexpr = "v:lua.vim.treesitter.foldexpr()";
      foldlevel = 99;
      foldenable = true;

      pumblend = 10;
      winblend = 0;
    };
  };
}
