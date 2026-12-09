local paths = require("custom.paths")

local M = {}

M.default_java_ver = "21"

local function java_executable(jdk_dir)
  return vim.fs.joinpath(jdk_dir, "bin", "java.exe")
end

function M.get_exe_path(ver)
  local jdk_dir = assert(paths.jdk_dirs[ver], "No path configured for JDK " .. ver)
  local exe = java_executable(jdk_dir)
  assert(vim.fn.executable(exe) == 1, "JDK " .. ver .. " executable not found: " .. exe)
  return exe
end

function M.get_jdk_runtimes()
  local runtimes = {}
  for ver, path in pairs(paths.jdk_dirs) do
    if vim.fn.executable(java_executable(path)) == 1 then
      table.insert(runtimes, {
        name = "JavaSE-" .. ver,
        path = path,
        default = (ver == M.default_java_ver),
      })
    end
  end
  return runtimes
end

return M
