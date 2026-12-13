-- TODO: usar fzf y snacks
return {
  -- { import = "plugins.presets.vscode" },
  { import = "plugins.presets.personal" },
  -- { import = "plugins.presets.phone" },

  { import = "plugins.fixes.scrolloff" },

  {
    "module-bigfile",
    dir = SereneNvim.get_module_dir("bigfile"),
    -- virtual = true,
    lazy = false,
    main = "bigfile",
    opts = {
      size = SereneNvim.config.bigfile_size,
    },
  },
  -- TODO: probar rendimiento
  -- {
  --   "module-injections",
  --   dir = SereneNvim.get_module_dir("injections"),
  --   lazy = false,
  --   main = "injections",
  --   opts = {},
  -- },
  {
    "module-fix-auto-scroll",
    dir = SereneNvim.get_module_dir("fix-auto-scroll"),
    event = "BufLeave",
    main = "fix-auto-scroll",
    config = true,
  },

  -- {
  --   "BranimirE/fix-auto-scroll.nvim",
  --   event = "BufLeave",
  --   config = true,
  -- }

  {
    "module-serene.nvim",
    dir = SereneNvim.get_module_dir("serene.nvim"),
    event = "UIEnter",
    main = "serene.nvim",
    config = function()
      -- https://github.com/jackplus-xyz/binary.nvim
      require("serene").load()
    end,
  },

  --

  -- {
  --   "easymotion/vim-easymotion",
  --   init = function() vim.g.EasyMotion_do_shade = 0 end,
  --   event = "VeryLazy",
  -- },

  {
    "preservim/tagbar",
    lazy = false,
  },
  {
    "nvim-mini/mini.snippets",
    dependencies = { "rafamadriz/friendly-snippets" },
    config = function()
      local gen_loader = require("mini.snippets").gen_loader
      require("mini.snippets").setup({
        snippets = {
          gen_loader.from_runtime("**/loremipsum.json"),
          gen_loader.from_lang(),
        },
      })

      MiniSnippets.start_lsp_server()

      vim.defer_fn(function()
        vim.api.nvim_exec_autocmds("BufEnter", { buffer = 0, modeline = false })
      end, 300)
    end,
  },
  {
    "nvim-mini/mini.completion",
    dependencies = { "nvim-mini/mini.snippets" },
    event = "InsertEnter",
    config = function()
      require("mini.completion").setup()

      -- NOTE: mini.completion remueve los tags, revisar apply_config
      vim.opt.complete:append({ "t" })

      local imap_expr = function(lhs, rhs)
        vim.keymap.set("i", lhs, rhs, { expr = true })
      end
      imap_expr("<Tab>", [[pumvisible() ? "\<C-n>" : "\<Tab>"]])
      imap_expr("<S-Tab>", [[pumvisible() ? "\<C-p>" : "\<S-Tab>"]])

      vim.keymap.set("i", "<CR>", function()
        -- "\25" Equivale a <C-y> (acepta la selección)
        -- "\5"  Equivale a <C-e> (cierra menú)
        local npairs = require("nvim-autopairs")

        if vim.fn.pumvisible() ~= 0 then
          if vim.fn.complete_info({ "selected" }).selected ~= -1 then
            return "\25"
          else
            return "\5" .. npairs.autopairs_cr()
          end
        end

        return npairs.autopairs_cr()
      end, { expr = true, replace_keycodes = false })

      -- NOTE: completar clases css
      local group = vim.api.nvim_create_augroup("IskeywordInsertOnly", { clear = true })

      vim.api.nvim_create_autocmd("InsertEnter", {
        group = group,
        callback = function()
          vim.opt_local.iskeyword:append(".")
        end,
      })

      vim.api.nvim_create_autocmd("InsertLeave", {
        group = group,
        callback = function()
          vim.opt_local.iskeyword:remove(".")
        end,
      })
    end,
  },
}
