{
  pkgs,
  nixvim,
  ...
}:

let
  nixvim-pkgs = nixvim.inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  programs.nixvim = {
    enable = true;

    globals = {
      mapleader = ";";
      neovide_opacity = 0.95;
      neovide_normal_opacity = 0.95;
      neovide_scroll_animation_length = 0.1;
      minimap_git_colors = 1;
      minimap_highlight_search = 1;
      minimap_auto_start = 1;
    };

    opts = {
      guifont = "Monocraft:h10";
      termguicolors = true;
      number = true;
      relativenumber = true;
      softtabstop = 4;
      shiftwidth = 4;
      expandtab = true;
      tabstop = 4;
      updatetime = 500;
    };

    autoCmd = [
      {
        event = [ "FileType" ];
        pattern = [ "nix" ];
        command = "setlocal tabstop=2 shiftwidth=2 softtabstop=2 expandtab";
      }
      {
        event = [ "CursorHold" ];
        callback.__raw = ''
          function()
            vim.diagnostic.open_float(nil, { focus = false, scope = 'cursor', border = 'rounded' })
          end
        '';
      }
    ];

    keymaps = [
      {
        mode = "n";
        key = "<kEnter>";
        action = "<CR>";
        options = {
          remap = true;
          desc = "Enter (keypad) as Enter";
        };
      }
      {
        mode = "n";
        key = "<leader>m";
        action = ":MinimapToggle<CR>";
        options = {
          noremap = true;
          silent = true;
        };
      }
      {
        mode = "t";
        key = "<Esc>";
        action = "<C-\\><C-n>";
      }
    ];

    plugins.treesitter = {
      enable = true;
      settings = {
        highlight.enable = true;
        indent.enable = true;
      };
      grammarPackages = with nixvim-pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
        rust
        python
        javascript
        typescript
        html
        css
        json
        yaml
        toml
        markdown
        bash
        c
        cpp
        fish
        nix
        lua
        wgsl
      ];
    };

    extraPackages = with nixvim-pkgs; [
      python3
      ripgrep
    ];

    extraPlugins = with nixvim-pkgs.vimPlugins; [
      lazygit-nvim
      telescope-nvim
      legendary-nvim
      dressing-nvim
      minimap-vim
    ];

    plugins.lspconfig.enable = true;

    lsp = {
      inlayHints.enable = true;

      servers = {
        "*".config.capabilities.__raw = "require('blink-cmp').get_lsp_capabilities()";

        basedpyright.enable = true;
        clangd.enable = true;
        cssls.enable = true;
        fish_lsp.enable = true;
        html.enable = true;
        jsonls.enable = true;
        lua_ls = {
          enable = true;
          config.settings.Lua = {
            diagnostics.globals = [ "vim" ];
            telemetry.enable = false;
            workspace.checkThirdParty = false;
          };
        };
        nixd = {
          enable = true;
          config.settings.nixd = {
            nixpkgs.expr = "import (builtins.getFlake \"/home/tima/nixos\").inputs.nixpkgs { }";
            formatting.command = [ "nixfmt" ];
            options = {
              nixos.expr = "(builtins.getFlake \"/home/tima/nixos\").nixosConfigurations.timabook.options";
              home-manager.expr = "(builtins.getFlake \"/home/tima/nixos\").homeConfigurations.tima.options";
            };
          };
        };
        taplo.enable = true;
        ts_ls.enable = true;
        yamlls.enable = true;
      };

      keymaps = [
        {
          mode = "n";
          key = "gd";
          lspBufAction = "definition";
          options.desc = "LSP: go to definition";
        }
        {
          mode = "n";
          key = "gD";
          lspBufAction = "declaration";
          options.desc = "LSP: go to declaration";
        }
        {
          mode = "n";
          key = "K";
          lspBufAction = "hover";
          options.desc = "LSP: hover";
        }
        {
          mode = "n";
          key = "<leader>ca";
          lspBufAction = "code_action";
          options.desc = "LSP: code action";
        }
        {
          mode = "n";
          key = "<leader>rn";
          lspBufAction = "rename";
          options.desc = "LSP: rename";
        }
      ];
    };

    plugins.blink-cmp = {
      enable = true;
      setupLspCapabilities = false;
      settings = {
        keymap = {
          preset = "super-tab";
          "<Tab>" = [
            "select_next"
            "snippet_forward"
            "fallback"
          ];
          "<S-Tab>" = [
            "select_prev"
            "snippet_backward"
            {
              __raw = ''
                function(cmp)
                  if not cmp.is_menu_visible() then
                    return vim.api.nvim_replace_termcodes("<C-h>", true, false, true)
                  end
                end
              '';
            }
          ];
          "<CR>" = [
            "accept"
            "fallback"
          ];
          "<kEnter>" = [
            "accept"
            "fallback"
          ];
        };
        completion.documentation.auto_show = true;
        signature.enabled = true;
      };
    };

    plugins.rustaceanvim = {
      enable = true;
      settings.server.default_settings.rust-analyzer = {
        check.command = "clippy";
      };
    };

    plugins.conform-nvim = {
      enable = true;
      autoInstall.enable = true;
      settings = {
        notify_no_formatters = false;
        formatters_by_ft = {
          fish = [ "fish_indent" ];
          lua = [ "stylua" ];
          nix = [ "nixfmt" ];
          python = [ "ruff_format" ];
          rust = [ "rustfmt" ];
          toml = [ "taplo" ];
        };
        format_on_save = {
          timeout_ms = 500;
          lsp_format = "fallback";
        };
      };
    };

    plugins.gitsigns.enable = true;
    plugins.schemastore.enable = true;
    plugins.neocord = {
      enable = true;
      settings.enable_line_number = 0;
    };
    diagnostic.settings = {
      virtual_text = false;
      virtual_lines = false;
    };

    plugins.fidget = {
      enable = true;
      settings.notification.window = {
        x_padding = 12;
        winblend = 0;
        normal_hl = "NormalFloat";
        border = "rounded";
      };
    };
    plugins.trouble.enable = true;
    plugins.which-key.enable = true;

    plugins.neo-tree = {
      enable = true;
      settings = {
        filesystem = {
          filtered_items = {
            visible = true;
            hide_dotfiles = false;
            hide_gitignored = true;
          };
        };
      };
    };

    plugins.lualine = {
      enable = true;
      settings = {
        options = {
          icons_enabled = true;
          theme = "iceberg_dark";
          component_separators = {
            left = "";
            right = "";
          };
          section_separators = {
            left = "";
            right = "";
          };
          disabled_filetypes = {
            statusline = [ ];
            winbar = [ ];
          };
          always_divide_middle = true;
          globalstatus = false;
          refresh = {
            statusline = 1000;
            tabline = 1000;
            winbar = 1000;
          };
        };
        sections = {
          lualine_a = [ "mode" ];
          lualine_b = [
            "branch"
            "diff"
            "diagnostics"
          ];
          lualine_c = [ "filename" ];
          lualine_x = [
            "encoding"
            "fileformat"
            "filetype"
          ];
          lualine_y = [ "progress" ];
          lualine_z = [ "location" ];
        };
        inactive_sections = {
          lualine_c = [ "filename" ];
          lualine_x = [ "location" ];
        };
      };
    };

    plugins.colorizer = {
      enable = true;
      settings = {
        filetypes = [ "*" ];
        user_default_options = {
          RGB = true;
          RRGGBB = true;
          names = true;
          RRGGBBAA = true;
          AARRGGBB = true;
          rgb_fn = true;
          hsl_fn = true;
          css = true;
          css_fn = true;
          mode = "background";
          tailwind = true;
          sass = {
            enable = false;
            parsers = [ "css" ];
          };
          virtualtext = "■";
          always_update = false;
        };
        buftypes = { };
      };
    };

    plugins.crates.enable = true;

    plugins.indent-blankline = {
      enable = true;
      settings = {
        scope = {
          char = "▌";
          show_start = false;
          show_end = false;
        };
      };
    };

    plugins.mini-starter.enable = true;
    plugins.mini-cursorword.enable = true;
    plugins.mini-fuzzy.enable = true;
    plugins.mini-hipatterns.enable = true;
    plugins.mini-map.enable = true;
    plugins.mini-comment.enable = true;
    plugins.mini-move.enable = true;
    plugins.mini-trailspace.enable = true;

    extraConfigLuaPre = ''
      do
        local apply = require('blink.cmp.keymap.apply')
        local set = apply.set
        apply.set = function(mode, key, callback, desc)
          if mode ~= 'i' and mode ~= 's' then
            return set(mode, key, callback, desc)
          end
          vim.api.nvim_set_keymap(mode, key, "", {
            callback = callback,
            expr = true,
            silent = true,
            noremap = true,
            replace_keycodes = false,
            desc = desc or 'blink.cmp',
          })
        end
      end
    '';

    extraConfigLua = ''
      <<<<<<< HEAD
            vim.g.neovide_opacity = 0.95
            vim.g.neovide_normal_opacity = 0.95
            vim.g.neovide_scroll_animation_length = 0.1
            vim.g.minimap_git_colors = 1
            vim.g.minimap_highlight_search = 1
            vim.g.minimap_auto_start = 1
            vim.o.guifont = "Monocraft:h11"

            vim.opt.termguicolors = true
            vim.wo.number = true
            vim.wo.relativenumber = true
            vim.o.softtabstop = 4
            vim.o.shiftwidth = 4
            vim.o.expandtab = true
            vim.o.tabstop = 4
            vim.g.mapleader = ';'
            vim.keymap.set('n', '<kEnter>', '<CR>', { remap = true, desc = 'Enter (keypad) as Enter' })
            vim.o.updatetime = 500
            vim.api.nvim_create_autocmd('CursorHold', {
              callback = function()
                vim.diagnostic.open_float(nil, { focus = false, scope = 'cursor', border = 'rounded' })
              end,
            })

            pcall(function() require('mini.starter').setup() end)
            pcall(function() require('mini.cursorword').setup() end)
            pcall(function() require('mini.fuzzy').setup() end)
            pcall(function() require('mini.hipatterns').setup() end)
            pcall(function() require('mini.map').setup() end)
            pcall(function() require('mini.comment').setup() end)
            pcall(function() require('mini.move').setup() end)
            pcall(function() require('mini.trailspace').setup() end)

            pcall(function() require('crates').setup() end)
            pcall(function() require("ibl").setup({
              scope = {
                char = "▌",
                show_start = false,
                show_end = false,
              }
            }) end)

            pcall(function()
              local lualine = require('lualine')
              lualine.setup {
                options = {
                  icons_enabled = true,
                  theme = 'iceberg_dark',
                  component_separators = { left = '', right = '' },
                  section_separators = { left = '', right = '' },
                  disabled_filetypes = { statusline = {}, winbar = {} },
                  always_divide_middle = true,
                  globalstatus = false,
                  refresh = { statusline = 1000, tabline = 1000, winbar = 1000 }
                },
                sections = {
                  lualine_a = {'mode'},
                  lualine_b = {'branch', 'diff', 'diagnostics'},
                  lualine_c = {'filename'},
                  lualine_x = {'encoding', 'fileformat', 'filetype'},
                  lualine_y = {'progress'},
                  lualine_z = {'location'}
                },
                inactive_sections = {
                  lualine_c = {'filename'},
                  lualine_x = {'location'}
                },
              }
            end)

            pcall(function()
              local neotree = require('neo-tree')
              neotree.setup {
                filesystem = {
                  filtered_items = {
                    visible = true,
                    hide_dotfiles = false,
                    hide_gitignored = true,
                  }
                }
              }
            end)

            pcall(function()
              require("colorizer").setup {
                filetypes = { "*" },
                user_default_options = {
                  RGB = true,
                  RRGGBB = true,
                  names = true,
                  RRGGBBAA = true,
                  AARRGGBB = true,
                  rgb_fn = true,
                  hsl_fn = true,
                  css = true,
                  css_fn = true,
                  mode = "background",
                  tailwind = true,
                  sass = { enable = false, parsers = { "css" },
                },
                virtualtext = "■", always_update = false },
                buftypes = {},
              }
            end)

            pcall(function() require("barbecue.ui").toggle(true) end)

            vim.keymap.set('n', '<leader>m', ':MinimapToggle<CR>', { noremap = true, silent = true })
      =======
      >>>>>>> 011e121 (Port nvim Lua config to native nixvim options)
            vim.cmd('highlight Normal guibg=#050010')

            vim.api.nvim_create_user_command('Diff', function()
              local b1, b2 = vim.api.nvim_create_buf(false, true), vim.api.nvim_create_buf(false, true)
              for _, b in ipairs({b1, b2}) do
                vim.api.nvim_set_option_value('buftype', 'nofile', { buf = b })
                vim.api.nvim_set_option_value('bufhidden', 'wipe', { buf = b })
                vim.api.nvim_set_option_value('swapfile', false, { buf = b })
              end

              vim.cmd('vsplit')
              vim.api.nvim_win_set_buf(0, b2)
              vim.cmd('wincmd l')
              vim.api.nvim_win_set_buf(0, b1)

              vim.cmd('diffthis | wincmd h | diffthis')

              for _, win in ipairs(vim.api.nvim_list_wins()) do
                vim.wo[win].wrap = true
              end

              vim.o.diffopt = "internal,filler,closeoff,algorithm:minimal,indent-heuristic,linematch:50"
            end, { desc = "Open two scratch buffers for diffing" })
    '';
  };
}
