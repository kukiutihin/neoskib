return {
  "olimorris/codecompanion.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    display = {
      chat = {
        window = {
          layout = "vertical",
          position = "right",
          width = 0.45,
        },
      },
    },
    strategies = {
      chat = {
        adapter = "deepseek",
        tools = {
          opts = {
            default_tools = {
              "buffer",
            },
            auto_submit_errors = true,
            auto_submit_success = true,
          },
        },
      },
      inline = { adapter = "deepseek" },
    },
    adapters = {
      http = {
        deepseek = function()
          return require("codecompanion.adapters").extend("deepseek", {
            env = {
              api_key = function()
                return os.getenv("DEEPSEEK_API_KEY")
              end,
            },
            parameters = {
              parallel_tool_calls = false,
            },
            schema = {
              max_tokens = {
                default = 16384,
              },
            },
          })
        end,
      },
    },
  },
}
