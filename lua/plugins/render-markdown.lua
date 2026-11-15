return {
  -- Affected by LazyVim extra "lang.markdown"
  "MeanderingProgrammer/render-markdown.nvim",
  opts = {
    heading = {
      icons = {
        "██ ",
        "▊█ ",
        "▊▊█ ",
        "▊▊▊█ ",
        "▊▊▊▊█ ",
        "▊▊▊▊▊█ ",
      },
      position = "inline",
    },
    latex = {
      converter = { "latex2text", "pandoc" },
    },
  },
}
