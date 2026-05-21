{ ... }:

{
  programs.nixvim = {
    globals = {
      colorscheme = "catppuccin-macchiato";
    };

    opts = {
      shell = "fish";
    };

    performance = {
      byteCompileLua.enable = true;
    };
  };
}
