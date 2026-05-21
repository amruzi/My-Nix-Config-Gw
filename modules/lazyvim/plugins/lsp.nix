{ ... }:

{
  programs.nixvim = {
    plugins = {
      lsp.enable = true;

      cmp = {
        enable = true;
        autoEnableSources = true;

        settings = {
          sources = [
            { name = "nvim_lsp"; }
            { name = "buffer"; }
            { name = "path"; }
          ];

          mapping = {
            "<C-Space>" = "cmp.mapping.complete()";
            "<CR>" = "cmp.mapping.confirm({ select = true })";
          };
        };
      };

      mason.enable = true;

      mason-lspconfig.enable = true;

      luasnip.enable = true;
    };
  };
}
