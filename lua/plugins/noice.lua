return {
  "folke/noice.nvim",
  opts = {
    presets = {
      bottom_search = false,
    },
    cmdline = {
      format = {
        IncRename = {
          title = " Rename ",
          opts = {
            relative = "editor",
            position = { row = 3, col = "50%" },
            size = { min_width = 60 },
          },
        },
      },
    },
  },
}
