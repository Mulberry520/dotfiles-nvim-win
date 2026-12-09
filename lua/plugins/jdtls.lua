return {
  -- Affected by LazyVim extra "lang.java"
  "mfussenegger/nvim-jdtls",
  opts = function(_, opts)
    local java = require("custom.java")

    local java_exe = java.get_exe_path("25")
    table.insert(opts.cmd, 2, "--java-executable")
    table.insert(opts.cmd, 3, java_exe)
    opts.settings = vim.tbl_deep_extend("force", opts.settings or {}, {
      java = {
        configuration = {
          runtimes = java.get_jdk_runtimes(),
        },
      },
    })
  end,
}
