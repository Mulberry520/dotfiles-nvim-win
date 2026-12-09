return {
  -- Affected by LazyVim extra "lang.markdown"
  "iamcco/markdown-preview.nvim",
  init = function()
    vim.g.mkdp_page_title = "${name}.md"
    vim.g.mkdp_combine_preview = 1
    vim.g.mkdp_preview_options = {
      mkit = { breaks = true },
      katex = { strict = "warn", trust = true },
      maid = { theme = "neutral", useMaxWidth = false },
    }
  end,

  build = function(plugin)
    local yarn_path = vim.fn.exepath("yarn.cmd")
    if yarn_path == "" then
      error("[markdown-preview] yarn.cmd was not found on PATH")
    end

    -- Run the Windows batch shim from app/ and preserve the upstream lockfile.
    local powershell = vim.fn.executable("pwsh") == 1 and "pwsh" or "powershell"
    local result = vim.system({
      powershell,
      "-NoProfile",
      "-NonInteractive",
      "-Command",
      "& $env:MKDP_YARN_CMD install --frozen-lockfile; exit $LASTEXITCODE",
    }, {
      cwd = vim.fs.joinpath(plugin.dir, "app"),
      env = { MKDP_YARN_CMD = yarn_path },
      text = true,
    }):wait()
    if result.code ~= 0 then
      error(("[markdown-preview] yarn install failed (exit %d)\n%s%s"):format(
        result.code,
        result.stdout,
        result.stderr
      ))
    end
  end,
}
