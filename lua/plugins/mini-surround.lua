return {
  "nvim-mini/mini.surround",
  keys = {
    { ";;", "gsa", mode = { "n", "x" }, remap = true, desc = "Add Surrounding" },
    { ";d", "gsd", remap = true, desc = "Delete Surrounding" },
    { ";r", "gsr", remap = true, desc = "Replace Surrounding" },
  },
}
