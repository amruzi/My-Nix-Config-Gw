{ ... }:

{
  programs.nixvim = {
    autoCmd = [
      {
        event = [ "ColorScheme" ];

        callback = {
          __raw = ''
            function()
              local hl = vim.api.nvim_set_hl

              local groups = {
                "Normal",
                "NormalNC",
                "NormalFloat",
                "FloatBorder",
                "SignColumn",
                "FoldColumn",
                "VertSplit",
                "StatusLine",
                "StatusLineNC",
                "WinBar",
                "WinBarNC",
                "NeoTreeNormal",
                "NeoTreeNormalNC",
                "TelescopeNormal",
                "TelescopeBorder",
                "BufferLineFill",
              }

              for _, g in ipairs(groups) do
                hl(0, g, { bg = "none" })
              end
            end
          '';
        };
      }

      {
        event = [ "UIEnter" ];

        once = true;

        callback = {
          __raw = ''
            function()
              local hl = vim.api.nvim_set_hl

              local groups = {
                "Normal",
                "NormalNC",
                "NormalFloat",
                "FloatBorder",
                "SignColumn",
                "FoldColumn",
                "VertSplit",
                "StatusLine",
                "StatusLineNC",
                "WinBar",
                "WinBarNC",
                "NeoTreeNormal",
                "NeoTreeNormalNC",
                "TelescopeNormal",
                "TelescopeBorder",
                "BufferLineFill",
              }

              for _, g in ipairs(groups) do
                hl(0, g, { bg = "none" })
              end
            end
          '';
        };
      }
    ];
  };
}
