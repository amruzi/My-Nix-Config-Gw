{ pkgs, ... }:

# let
#   love2d-api = pkgs.fetchFromGitHub {
#     owner = "LuaCATS";
#     repo = "love2d";
#     rev = "main";
#     hash = "sha256-OTx3cAfCOV1SSYFxYw3k/NvTWnpfsK3FQflRs8cQcF8=";
#   };
# in
{
  programs.nixvim = {
    extraPackages = with pkgs; [
      flutter
      dart

      lua-language-server

      vscode-langservers-extracted
      emmet-language-server
      intelephense
    ];

    plugins = {
      image = {
        enable = true;

        backend = "kitty";

        integrations = {
          markdown = {
            enabled = true;
          };

          neotree = {
            enabled = false;
          };
        };

        maxWidth = 80;

        hijackFilePatterns = [
          "*.png"
          "*.jpg"
          "*.jpeg"
          "*.webp"
        ];
      };

      lsp = {
        enable = true;

        servers = {
          lua_ls = {
            enable = true;

            settings = {
              Lua = {
                runtime = {
                  version = "LuaJIT";
                };

                diagnostics = {
                  globals = [ "love" ];
                };

                # workspace = {
                  # checkThirdParty = false;
		  # library = [
		    # "${love2d-api}/library"
		    # "${pkgs.lua-language-server}/share/lua-language-server/meta/3rd/love2d/library"
		    # "/home/amruzi-aspire/.local/share/love2d-api"
		    # "\${3rd}/love2d/library"
		  # ];
                # };

		telemetry = {
        	  enable = false;
      		};
              };
            };
          };

          gdscript = {
	    enable = true;
	    package = null;
	  };

          intelephense = {
	    enable = true;
	    package = null;
	  };

          emmet_ls = {
            enable = true;

            filetypes = [
              "html"
              "css"
              "scss"
              "javascriptreact"
              "typescriptreact"
              "php"
            ];
          };
        };
      };

      flutter-tools = {
        enable = true;

        settings = {
          widget_guides = {
            enabled = true;
          };

          closing_tags = {
            highlight = "Comment";
          };

          # lsp = {
          #   color = {
          #     enabled = true;
          #   };
          #
          #   settings = {
          #     showTodos = true;
          #     completeFunctionCalls = true;
          #   };
          # };
	  on_attach = ''
            function(client, bufnr)
              if vim.lsp.document_color and vim.lsp.document_color.enable then
                vim.lsp.document_color.enable(true, { bufnr = bufnr })
              end
            end
	  '';
        };
      };

      love.enable = true;
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>Vv";
        action = "<cmd>LoveRun<CR>";
        options.desc = "Run LOVE";
      }

      {
        mode = "n";
        key = "<leader>Vs";
        action = "<cmd>LoveStop<CR>";
        options.desc = "Stop LOVE";
      }
    ];
  };
}
