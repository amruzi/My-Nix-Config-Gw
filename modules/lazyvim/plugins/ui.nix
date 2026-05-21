{ ... }:

{
  programs.nixvim = {
    colorschemes.catppuccin = {
      enable = true;

      settings = {
        flavour = "macchiato";
        transparent_background = true;

	styles = {
          sidebars = [ "transparent" ];
          floats = [ "transparent" ];
        };

	integrations = {
          cmp = true;
          gitsigns = true;
          mason = true;
          mini = true;
          neo_tree = true;
          noice = true;
          notify = true;
          snacks = true;
          telescope = true;
          treesitter = true;
          which_key = true;
        };
      };
    };

    plugins = {
      bufferline.enable = true;

      lualine.enable = true;

      telescope.enable = true;

      neo-tree = {
        enable = true;
       
        settings = {
          filesystem = {
            filtered_items = {
              visible = true;
              hide_dotfiles = false;
              hide_gitignored = true;
            };
          };
       
          window = {
            position = "right";
          };
        };
      };

      web-devicons.enable = true;

      treesitter.enable = true;

      which-key.enable = true;
      
      noice.enable = true;

      notify.enable = true;

      dressing.enable = true;
    };
  };
}
