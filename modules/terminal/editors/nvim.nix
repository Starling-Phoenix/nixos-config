{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    gcc
    gnumake
    tree-sitter
  ];

  programs.nixvim = {
    enable = true;

    plugins = {

      ############################
      ## Treesitter
      ############################
      treesitter = {
        enable = true;

        ensureInstalled = [
          "lua" "vim" "vimdoc" "bash" "python" "javascript" "typescript"
          "json" "yaml" "html" "css" "markdown" "markdown_inline"
          "regex" "c" "cpp" "rust" "go"
        ];

        highlight.enable = true;
        indent.enable = true;
      };

      ############################
      ## Telescope
      ############################
      telescope.enable = true;
      telescope.extensions = {
        fzf-native.enable = true;
        file-browser.enable = true;
        ui-select.enable = true;
        zoxide.enable = true;
        project.enable = true;
        media-files.enable = true;
      };

      ############################
      ## Editing
      ############################
      comment.enable = true;
      vim-surround.enable = true;  # renamed from "surround"

      ############################
      ## Markdown
      ############################
      render-markdown.enable = true;
      table-mode.enable = true;
      telekasten.enable = true;

      ############################
      ## LSP
      ############################
      lsp = {
        enable = true;

        servers = {
          lua_ls.enable = true;

          # renamed from tsserver → ts_ls
          ts_ls.enable = true;

          pyright.enable = true;

          rust_analyzer = {
            enable = true;
            installCargo = true;   # remove warning
            installRustc = true;   # remove warning
          };

          gopls.enable = true;
        };
      };

      ############################
      ## Completion
      ############################
      cmp = {
        enable = true;
        sources = [
          { name = "nvim_lsp"; }
          { name = "buffer"; }
          { name = "path"; }
          { name = "cmdline"; }
          { name = "nvim_lua"; }
          { name = "dictionary"; }
          { name = "calc"; }
          { name = "spell"; }
          { name = "treesitter"; }
          { name = "latex_symbols"; }
        ];
      };

      ############################
      ## Formatting & Linting
      ############################
      none-ls.enable = true;

      ############################
      ## Debugging
      ############################
      dap.enable = true;

      ############################
      ## UI
      ############################
      web-devicons.enable = true;
      lualine.enable = true;
      bufferline.enable = true;
      alpha = { enable = true; settings.layout = [ { type = "text"; val = [ " ███╗ ██╗██╗ ██╗██╗███╗ ███╗" " ████╗ ██║██║ ██║██║████╗ ████║" " ██╔██╗ ██║██║ ██║██║██╔████╔██║" " ██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║" " ██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║" " ╚═╝ ╚═══╝ ╚═══╝ ╚═╝╚═╝ ╚═╝" ]; opts = { position = "center"; hl = "Type"; }; } { type = "padding"; val = 2; } { type = "text"; val = "Press <leader>ff to find files"; opts = { position = "center"; hl = "Keyword"; }; } ]; }; 

      ############################
      ## Git
      ############################
      gitsigns.enable = true;
      fugitive.enable = true;

      ############################
      ## Misc
      ############################
      harpoon.enable = true;
      vim-dadbod.enable = true;
      vim-dadbod-completion.enable = true;
      vim-dadbod-ui.enable = true;
    };
  };
  
#  extraLuaConfig = ''
#    vim.api.nvim_create_autocmd("FileType", {
#      pattern = { "markdown" },
#      callback = function()
#        vim.treesitter.start()
#      end,
#    })
#  '';

}

