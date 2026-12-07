return {
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    init = function()
      SereneNvim.on_very_lazy(function()
        Snacks.toggle
          .new({
            name = "Auto Pairs",
            get = function()
              return not require("nvim-autopairs").state.disabled
            end,
            set = function(state)
              require("nvim-autopairs").state.disabled = not state
            end,
          })
          :map("<leader>op")
      end)
    end,
    opts = {
      check_ts = true,
      -- mini completion check this
      map_cr = false,
    },
    config = function(_, opts)
      local npairs = require("nvim-autopairs")
      local Rule = require("nvim-autopairs.rule")

      npairs.setup(opts)

      npairs.add_rules({
        Rule("$", "$", "typst"):with_cr(),
      })

      -- npairs.add_rules(require("nvim-autopairs.rules.endwise-elixir"))
      -- npairs.add_rules(require("nvim-autopairs.rules.endwise-lua"))
      -- npairs.add_rules(require("nvim-autopairs.rules.endwise-ruby"))
    end,
  },
  -- {
  --   "nvim-mini/mini.pairs",
  --   event = { "InsertEnter", "CmdlineEnter" },
  --   init = function()
  --     SereneNvim.on_very_lazy(function()
  --       Snacks.toggle({
  --         name = "Mini Pairs",
  --         get = function() return not vim.g.minipairs_disable end,
  --         set = function(state) vim.g.minipairs_disable = not state end,
  --       }):map("<leader>op")
  --     end)
  --   end,
  --   opts = {
  --     mappings = {
  --       ["<"] = {
  --         action = "close",
  --         pair = "><",
  --         neigh_pattern = "[^\\].",
  --         register = { bs = false },
  --       },
  --       ["$"] = {
  --         action = "close",
  --         pair = "$$",
  --         neigh_pattern = "[^\\].",
  --         register = { bs = false },
  --       },
  --     },
  --     modes = { insert = true, command = true, terminal = false },
  --     -- skip autopair when next character is one of these
  --     skip_next = [=[[%w%%%'%[%"%.%`%$]]=],
  --     -- skip autopair when the cursor is inside these treesitter nodes
  --     skip_ts = { "string" },
  --     -- skip autopair when next character is closing pair
  --     -- and there are more closing pairs than opening pairs
  --     skip_unbalanced = true,
  --     -- better deal with markdown code blocks
  --     markdown = true,
  --   },
  --   config = function(_, opts)
  --     local pairs = require("mini.pairs")
  --     pairs.setup(opts)
  --
  --     local open = pairs.open
  --     pairs.open = function(pair, neigh_pattern)
  --       if vim.fn.getcmdline() ~= "" then return open(pair, neigh_pattern) end
  --
  --       local o, c = pair:sub(1, 1), pair:sub(2, 2)
  --       local line = vim.api.nvim_get_current_line()
  --       local cursor = vim.api.nvim_win_get_cursor(0)
  --       local next = line:sub(cursor[2] + 1, cursor[2] + 1)
  --       local before = line:sub(1, cursor[2])
  --       if
  --         opts.markdown
  --         and o == "`"
  --         and vim.bo.filetype == "markdown"
  --         and before:match("^%s*``")
  --       then
  --         return "`\n```"
  --           .. vim.api.nvim_replace_termcodes("<up>", true, true, true)
  --       end
  --       if opts.skip_next and next ~= "" and next:match(opts.skip_next) then
  --         return o
  --       end
  --       if opts.skip_ts and #opts.skip_ts > 0 then
  --         local ok, captures = pcall(
  --           vim.treesitter.get_captures_at_pos,
  --           0,
  --           cursor[1] - 1,
  --           math.max(cursor[2] - 1, 0)
  --         )
  --         for _, capture in ipairs(ok and captures or {}) do
  --           if vim.tbl_contains(opts.skip_ts, capture.capture) then return o end
  --         end
  --       end
  --       if opts.skip_unbalanced and next == c and c ~= o then
  --         local _, count_open = line:gsub(vim.pesc(pair:sub(1, 1)), "")
  --         local _, count_close = line:gsub(vim.pesc(pair:sub(2, 2)), "")
  --         if count_close > count_open then return o end
  --       end
  --
  --       return open(pair, neigh_pattern)
  --     end
  --   end,
  -- },
}
