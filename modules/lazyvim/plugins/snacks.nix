{ ... }:

{
  programs.nixvim = {
    plugins.snacks = {
      enable = true;

      settings = {
        terminal = {
          win = {
            height = 0.2;
          };
        };
      };
    };
  };
}
