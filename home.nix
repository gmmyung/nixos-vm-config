{ pkgs, ... }:

let
  moshi-hook = pkgs.callPackage ./pkgs/moshi-hook.nix { };
in
{
  home.username = "gmmyung";
  home.homeDirectory = "/home/gmmyung";
  home.stateVersion = "26.05";
  home.packages = [
    pkgs.codex
    pkgs.gh
    pkgs.home-manager
    pkgs.lazygit
    pkgs.mosh
    pkgs.tmux
    moshi-hook
  ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    nixpkgs.source = pkgs.path;

    extraPackages = with pkgs; [
      cmake-language-server
      fd
      gcc
      lua-language-server
      nodejs
      pyright
      ripgrep
      rust-analyzer
      tree-sitter
      typescript-language-server
      vscode-langservers-extracted
    ];

    globals = {
      mapleader = " ";
      maplocalleader = " ";
      clipboard = "osc52";
    };

    clipboard.providers.wl-copy.enable = true;
    clipboard.register = "unnamedplus";

    opts = {
      number = true;
      relativenumber = true;
      termsync = false;
      clipboard = "unnamedplus";
    };

    colorschemes.gruvbox.enable = true;

    plugins = {
      comment.enable = true;
      web-devicons.enable = true;

      lualine = {
        enable = true;
        settings = {
          options = {
            icons_enabled = true;
            theme = "gruvbox";
            component_separators = {
              left = "|";
              right = "|";
            };
            section_separators = {
              left = "";
              right = "";
            };
            disabled_filetypes = {
              statusline = [ ];
              winbar = [ ];
            };
            ignore_focus = [ ];
            always_divide_middle = true;
            globalstatus = false;
          };
          sections = {
            lualine_a = [
              {
                __unkeyed-1 = "mode";
                fmt.__raw = "function(str) return str:sub(1, 1) end";
              }
            ];
            lualine_b = [ "branch" "tag" "diff" "diagnostics" ];
            lualine_c = [ "filename" ];
            lualine_x = [
              {
                __unkeyed-1 = "encoding";
                fmt.__raw = "function(str) return str:upper() end";
              }
              {
                __unkeyed-1 = "fileformat";
                icons_enabled = false;
                fmt.__raw = "function(str) return str:upper() end";
              }
              "filetype"
            ];
            lualine_y = [ "progress" ];
            lualine_z = [ "location" ];
          };
          inactive_sections = {
            lualine_a = [ ];
            lualine_b = [ ];
            lualine_c = [ "filename" ];
            lualine_x = [ "location" ];
            lualine_y = [ ];
            lualine_z = [ ];
          };
          tabline = { };
          winbar = { };
          inactive_winbar = { };
          extensions = [ ];
        };
      };

      lsp = {
        enable = true;
        servers = {
          lua_ls = {
            enable = true;
            settings.Lua = {
              runtime = {
                version = "LuaJIT";
                path = [
                  "lua/?.lua"
                  "lua/?/init.lua"
                ];
              };
              workspace = {
                checkThirdParty = false;
                library.__raw = "{ vim.env.VIMRUNTIME }";
              };
            };
          };
          cmake.enable = true;
          ts_ls.enable = true;
          clangd.enable = true;
          rust_analyzer = {
            enable = true;
            installCargo = true;
            installRustc = true;
          };
          cssls.enable = true;
          pyright.enable = true;
          html.enable = true;
          jsonls.enable = true;
        };
      };

      blink-cmp = {
        enable = true;
        settings = {
          keymap.preset = "default";
          appearance.nerd_font_variant = "mono";
          completion.documentation.auto_show = false;
          sources.default = [ "lsp" "path" "buffer" ];
          fuzzy.implementation = "prefer_rust_with_warning";
        };
      };

      treesitter = {
        enable = true;
        grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
          c
          cmake
          cpp
          css
          html
          javascript
          json
          lua
          markdown
          markdown_inline
          nix
          python
          rust
          toml
          tsx
          typescript
          yaml
        ];
      };

      telescope = {
        enable = true;
        extensions.file-browser = {
          enable = true;
          settings = {
            hijack_netrw = true;
            git_status = false;
            no_ignore = true;
          };
        };
        settings.defaults.borderchars = [ "─" "│" "─" "│" "┌" "┐" "┘" "└" ];
      };

      todo-comments = {
        enable = true;
        settings = { };
      };
    };

    extraConfigLua = ''
      vim.api.nvim_set_keymap('t', '<Esc><Esc>', '<C-\\><C-n>', { noremap = true, silent = true })

      vim.api.nvim_create_autocmd('TextYankPost', {
        desc = 'Highlight when yanking (copying) text',
        group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
        callback = function()
          vim.highlight.on_yank()
        end,
      })

      local function set_tab_settings(filetype, tabwidth, expandtab)
        vim.api.nvim_exec2(string.format([[
          augroup %s_settings
            autocmd!
            autocmd BufEnter *.%s setlocal tabstop=%d shiftwidth=%d %s softtabstop=%d
          augroup END
        ]], filetype, filetype, tabwidth, tabwidth, expandtab and "expandtab" or "noexpandtab", tabwidth), { output = false })
      end

      set_tab_settings('lua', 2, false)
      set_tab_settings('rs', 4, false)
      set_tab_settings('md', 2, true)
      set_tab_settings('json', 2, true)
      set_tab_settings('toml', 2, true)
      set_tab_settings('yaml', 2, true)
      set_tab_settings('nix', 2, true)
      set_tab_settings('html', 2, true)
      set_tab_settings('xml', 2, true)
      set_tab_settings('sdf', 2, true)
      set_tab_settings('svg', 2, true)
      set_tab_settings('urdf', 2, true)
      set_tab_settings('css', 2, true)
      set_tab_settings('js', 2, true)
      set_tab_settings('ts', 2, true)
      set_tab_settings('jsx', 2, true)
      set_tab_settings('tsx', 2, true)
      set_tab_settings('c', 2, true)
      set_tab_settings('cpp', 2, true)
      set_tab_settings('h', 2, true)
      set_tab_settings('hpp', 2, true)
      set_tab_settings('cmake', 2, true)

      vim.api.nvim_set_keymap('n', '<C-S-h>', '<C-w>h', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', '<C-S-j>', '<C-w>j', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', '<C-S-k>', '<C-w>k', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', '<C-S-l>', '<C-w>l', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('t', '<C-S-h>', '<C-\\><C-n><C-w>h', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('t', '<C-S-j>', '<C-\\><C-n><C-w>j', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('t', '<C-S-k>', '<C-\\><C-n><C-w>k', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('t', '<C-S-l>', '<C-\\><C-n><C-w>l', { noremap = true, silent = true })

      vim.api.nvim_set_keymap('n', '<C-S-u>', '<C-w><', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', '<C-S-p>', '<C-w>>', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', '<C-S-i>', '<C-w>+', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', '<C-S-o>', '<C-w>-', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('t', '<C-S-u>', '<C-\\><C-n><C-w><i', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('t', '<C-S-p>', '<C-\\><C-n><C-w>>i', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('t', '<C-S-i>', '<C-\\><C-n><C-w>+i', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('t', '<C-S-o>', '<C-\\><C-n><C-w>-i', { noremap = true, silent = true })

      vim.api.nvim_set_keymap('n', '<C-d>', '<C-d>zz', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', '<C-u>', '<C-u>zz', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', 'n', 'nzz', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', 'N', 'Nzz', { noremap = true, silent = true })

      vim.keymap.set('n', '<Leader>d', '<cmd>Telescope file_browser<cr>', { desc = 'Telescope file browser' })
      vim.keymap.set('n', '<Leader>b', '<cmd>Telescope buffers<cr>', { desc = 'Telescope buffers' })
      vim.keymap.set('n', '<Leader>f', '<cmd>Telescope find_files<cr>', { desc = 'Telescope find files' })
      vim.keymap.set('n', '<Leader>g', '<cmd>Telescope git_files<cr>', { desc = 'Telescope git files' })
      vim.keymap.set('n', '<Leader>l', '<cmd>Telescope live_grep<cr>', { desc = 'Telescope live grep' })
      vim.keymap.set('n', '<Leader>h', '<cmd>Telescope diagnostics<cr>', { desc = 'Telescope diagnostics' })
      vim.keymap.set('n', '<Leader>T', '<cmd>TodoTelescope<cr>', { desc = 'Telescope todo comments' })
      vim.keymap.set('n', ']t', function() require('todo-comments').jump_next() end, { desc = 'Next todo comment' })
      vim.keymap.set('n', '[t', function() require('todo-comments').jump_prev() end, { desc = 'Prev todo comment' })

      vim.api.nvim_create_autocmd({ "TermOpen", "TermEnter", "BufEnter" }, {
        pattern = { "term://*" },
        callback = function()
          vim.wo.relativenumber = false
          vim.wo.number = false
          vim.o.signcolumn = "no"
          vim.cmd([[ startinsert ]])
        end,
      })

      vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = "*",
        callback = function(args)
          local has_formatter = next(vim.lsp.get_clients({
            bufnr = args.buf,
            method = vim.lsp.protocol.Methods.textDocument_formatting,
          })) ~= nil

          if has_formatter then
            vim.lsp.buf.format({ async = false, bufnr = args.buf })
          end
        end,
      })

      local function start_treesitter(buf)
        if vim.bo[buf].filetype ~= "" then
          pcall(vim.treesitter.start, buf)
        end
      end

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          start_treesitter(args.buf)
        end,
      })

      vim.schedule(function()
        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
          start_treesitter(buf)
        end
      end)
    '';
  };

  programs.btop = {
    enable = true;
    settings = {
      color_theme = "TTY";
      truecolor = true;
      theme_background = false;
      rounded_corners = false;
    };
  };

  programs.bash.enable = true;

  systemd.user.services.moshi-hook = {
    Unit = {
      Description = "Moshi hook daemon";
    };
    Service = {
      ExecStart = "${moshi-hook}/bin/moshi-hook serve";
      Restart = "on-failure";
      RestartSec = 5;
    };
    Install = {
      WantedBy = [ "default.target" ];
    };
  };

  programs.tmux = {
    enable = true;
    sensibleOnTop = true;
    keyMode = "vi";
    mouse = true;
    baseIndex = 1;
    escapeTime = 0;
    historyLimit = 10000;
    terminal = "tmux-256color";
    reverseSplit = true;
    customPaneNavigationAndResize = true;
    resizeAmount = 5;

    extraConfig = ''
      set -g renumber-windows on
      set -g set-clipboard on
      set -ag terminal-overrides ",xterm-256color:RGB"
      set -ag terminal-overrides ",tmux-256color:RGB"

      bind r source-file ~/.config/tmux/tmux.conf \; display-message "tmux config reloaded"

      set -g status-position top
      set -g status-style "bg=default,fg=colour245"
      set -g status-left "#[fg=colour109,bold]#S #[fg=colour245]| "
      set -g status-left-length 40
      set -g status-right ""
      set -g status-right-length 0
      setw -g window-status-current-style "fg=colour223,bold"
      setw -g window-status-format " #I:#W "
      setw -g window-status-current-format " #I:#W "
    '';
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Gyungmin Myung";
        email = "gmmyung@kaist.ac.kr";
      };
      init.defaultBranch = "main";
      color.ui = "auto";
      pull.ff = "only";
      push.default = "simple";
      safe.directory = "/etc/nixos";
      credential."https://github.com".helper = "!gh auth git-credential";
    };
  };

  programs.home-manager.enable = true;
}
