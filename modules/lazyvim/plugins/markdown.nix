{ ... }:

{
  programs.nixvim = {
    plugins = {
      render-markdown = {
        enable = true;

        settings = {
          completions = {
            lsp.enable = true;
          };

          code = {
            border = "thick";
          };
        };
      };

      colorizer = {
        enable = true;

        settings = {
          filetypes = [
            "css"
            "scss"
            "html"
            "javascript"
            "typescript"
            "dart"
            "lua"
            "php"
            "blade"
          ];

          user_default_options = {
            RGB = true;
            RRGGBB = true;
            names = false;
            RRGGBBAA = true;
            AARRGGBB = true;
            rgb_fn = true;
            hsl_fn = true;
            css = true;
            css_fn = true;
            mode = "background";
          };
        };
      };
    };
  };
}
