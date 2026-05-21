{ ... }:

{
  programs.nixvim = {
    plugins.treesitter = {
      enable = true;

      settings = {
        highlight.enable = true;

        indent.enable = true;

        ensure_installed = [
          "php"
          "phpdoc"
          "html"
          "css"
          "javascript"
          "json"
          "bash"
        ];
      };
    };
  };
}
