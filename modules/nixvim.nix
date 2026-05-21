{ config, pkgs, ... }:

{
  imports = [
    ./lazyvim/options.nix
    ./lazyvim/autocmd.nix
    ./lazyvim/keymaps.nix
    
    ./lazyvim/plugins/languages.nix
    ./lazyvim/plugins/treesitter.nix
    ./lazyvim/plugins/ui.nix
    ./lazyvim/plugins/snacks.nix
    ./lazyvim/plugins/markdown.nix
    ./lazyvim/plugins/editor.nix
    ./lazyvim/plugins/lsp.nix
    ./lazyvim/plugins/coding.nix
    ./lazyvim/plugins/themes.nix
  ];

  programs.nixvim = {
    enable = true;

    # plugins.lazyvim = {
    #   enable = true;
    # };

    # plugins.lazy = {
    #   enable = true;
    #
    #   plugins = [
    #     {
    #       pkg = pkgs.vimPlugins.nvim-cmp; # Diambil dari Nixpkgs deklaratif
    #       event = [ "InsertEnter" ];      # Trigger lazy load
    #       dependencies = [
    #         { pkg = pkgs.vimPlugins.cmp-buffer; }
    #         { pkg = pkgs.vimPlugins.cmp-path; }
    #       ];
    #       config = ''
    #         function()
    #           local cmp = require('cmp')
    #           cmp.setup({
    #             -- Konfigurasi Lua cmp Anda di sini
    #           })
    #         end
    #       '';
    #     }
    #
    #     {
    #       pkg = pkgs.vimPlugins.which-key-nvim;
    #       # Tentukan kapan plugin dimuat (misal saat menekan spasi/leader atau event tertentu)
    #       keys = [ "<leader>" ]; 
    #
    #       # Masukkan fungsi setup Lua di sini, BUKAN di extraLuaConfig global
    #       config = ''
    #         function()
    #           require("which-key").setup({
    #             -- Tulis konfigurasi which-key Anda di sini jika ada
    #           })
    #         end
    #       '';
    #     }
    #
    #     {
    #       pkg = pkgs.vimPlugins.nvim-treesitter.withAllGrammars;
    #       event = [ "BufReadPost" "BufNewFile" ];
    #       config = ''
    #         function()
    #           require('nvim-treesitter.configs').setup({
    #             highlight = {
    #               enable = true,
    #             },
    #             -- Komentar Lua yang benar menggunakan dua strip minus
    #           })
    #         end
    #       '';
    #     }
    #
    #     {
    #       programs.nixvim.plugins.lazy.plugins = [
    #         # Daftarkan Telescope di dalam list lazy lewat file ini
    #         {
    #           pkg = pkgs.vimPlugins.telescope-nvim;
    #           cmd = [ "Telescope" ]; # Dimuat hanya saat menjalankan perintah :Telescope
    #           dependencies = [
    #             { pkg = pkgs.vimPlugins.plenary-nvim; }
    #           ];
    #           config = ''
    #             function()
    #               local telescope = require('telescope')
    #               telescope.setup({
    #                 -- Taruh konfigurasi Lua telescope Anda di sini jika ada
    #               })
    #             end
    #           '';
    #         }
    #       ];
    #     }
    #   ];
    # };

    defaultEditor = true;
    vimAlias = true;
    viAlias = true;

    globals = {
      mapleader = " ";
      netrw_banner = 0;
    };

    opts = {
      number = true;
      relativenumber = true;
      shiftwidth = 2;
      tabstop = 2;
      softtabstop = 2;
      expandtab = true;
      wrap = false;
      clipboard = "unnamedplus";
      inccommand = "split";

      splitbelow = true;
      splitright = true;
      ignorecase = true;
      smartcase = true;
      laststatus = 3;
    };

  };
}
