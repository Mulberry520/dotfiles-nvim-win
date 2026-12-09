# 我的 Windows Neovim 配置

这是我日常在 Windows 上使用的 LazyVim 配置。README 主要用来查自己的按键、工具路径和安装步骤。想在另一台机器上使用的话，可以先用独立的配置目录试跑，再保留自己需要的部分。

## 安装和首次启动

1. 安装 Neovim 和 Git，并确认新开的终端里能运行 `nvim --version` 和 `git --version`。我当前使用 Neovim 0.12.6。
2. 建议装 PowerShell 7、ripgrep（`rg`）和 fd。想正确显示界面图标，可以在 Windows Terminal 中使用 Nerd Font。Java、.NET、Markdown 预览和 LaTeX 的依赖按需要安装。
3. 在 PowerShell 中运行下面的命令。这个例子用独立的 `NVIM_APPNAME`，可以和已有的 Neovim 配置并存。

```powershell
git clone https://github.com/Mulberry520/dotfiles-nvim-win.git "$env:LOCALAPPDATA\nvim-win"
$env:NVIM_APPNAME = 'nvim-win'
nvim
```

`NVIM_APPNAME` 在上面的例子里只对当前 PowerShell 会话生效。之后从新终端启动这份配置时，再设置一次。作为默认配置使用时，可以克隆到 `%LOCALAPPDATA%\nvim` 并直接运行 `nvim`。如果默认目录已经有配置，先备份。

首次启动会通过 Git 引导安装 lazy.nvim，随后由 Lazy 安装插件。打开相关项目后，用 `:LspInfo` 检查语言服务是否附加。遇到安装问题时，可以先用 `:Lazy` 看插件任务，再用 `:Mason` 和 `:MasonLog` 检查外部工具。

## 我的日常偏好

| 场景 | 当前设置 | 修改位置 |
| --- | --- | --- |
| 界面 | TokyoNight Night。长行自动折行，折行保留缩进 | [tokyonight.lua](lua/plugins/tokyonight.lua)、[options.lua](lua/config/options.lua) |
| 终端 | 优先用 PowerShell 7。终端模式下 `Ctrl+j` 发送换行。局部 Leader 是逗号 | [options.lua](lua/config/options.lua)、[keymaps.lua](lua/config/keymaps.lua) |
| 输入法 | `im-select.exe` 在退出插入模式、退出命令行、进入窗口或重新获焦时切到英文布局 `1033` | [im-select.lua](lua/plugins/im-select.lua) |
| 移动与包围 | Spider 接管 `w`、`e`、`b`，便于在标识符内部移动。`;;` 添加包围符，`;d` 删除，`;r` 替换 | [nvim-spider.lua](lua/plugins/nvim-spider.lua)、[mini-surround.lua](lua/plugins/mini-surround.lua) |
| 文件与搜索 | `<leader>fM` 在项目根目录打开 Mini Files。Snacks Picker 内用 `Ctrl+e` 切换输入、列表和预览窗格 | [mini-files.lua](lua/plugins/mini-files.lua)、[snacks.lua](lua/plugins/snacks.lua) |
| LSP 导航 | 通用映射用 Trouble 展示 `gd` 定义、`gr` 引用和 `gI` 实现。语言 extra 可以覆盖通用映射 | [trouble.lua](lua/plugins/trouble.lua) |
| 补全 | `Tab` 优先确认当前代码片段相关的候选或选中下一项，随后尝试片段跳转。Markdown 补全使用路径、片段和缓冲区内容 | [blink-cmp.lua](lua/plugins/blink-cmp.lua) |
| 缩进与拼写 | 多种语言的缩进宽度默认设为 4，项目的 EditorConfig 缩进设置优先。Go 和 Makefile 默认保留 Tab 字符。Java 和 Markdown 开启英文拼写检查，Markdown 的 `textwidth` 为 80 | [after/ftplugin](after/ftplugin)、[editor.lua](lua/custom/editor.lua)、[个人词表](spell/en.utf-8.add) |

## Windows 上的特殊处理

### Java

- [paths.lua](lua/custom/paths.lua) 集中维护我的 JDK 安装路径，使用固定目录是有意的。Java 路径指向 **JDK 根目录**，例如 `C:/dev/java/temurin-25.0.4.1`。换机器或升级 JDK 时，在这里改对应条目。
- [jdtls.lua](lua/plugins/jdtls.lua) 用 JDK 25 **启动语言服务器**。[java.lua](lua/custom/java.lua) 将 JDK 21 标记为**默认项目运行时**。这两个版本可以独立调整。启动用的 `java.exe` 缺失时会明确报错，其他失效的 JDK 路径会从运行时列表中跳过。
- 打开 Maven 或 Gradle 项目里的 `.java` 文件后，用 `:LspInfo` 验证。JDT LS 由 Mason 管理，Windows 的启动脚本还需要 Python。若更新因上游快照地址失效而失败，可以先保留可用的旧版。

### C# 和 XAML

- `lang.dotnet` extra 为 C# 提供 OmniSharp，另有 CSharpier 格式化和 netcoredbg 调试。装好 .NET SDK 后，在含 `.sln`、`.slnx` 或 `.csproj` 的项目里打开 `.cs` 文件，用 `:LspInfo` 检查 OmniSharp。
- 通常先打开 `:Mason`，退出面板后再运行 `:MasonInstall omnisharp`。如果日志显示 registry 请求了不存在的 Windows 压缩包，可以从官方发布页下载对应架构的压缩包。我目前用的是 v2.0.0 的 `omnisharp-win-x64.zip`，把包含 `OmniSharp.exe` 的目录加到 Windows 用户 `Path`。新开终端后，用 `:echo exepath('OmniSharp')` 确认可执行文件能被找到。独立安装时，Mason 面板可能显示未安装。 [OmniSharp 官方发布页](https://github.com/OmniSharp/omnisharp-roslyn/releases)
- [options.lua](lua/config/options.lua) 用 `vim.filetype.add` 把 `.xaml` 识别为 XML，启用 XML 语法高亮。`.xaml.cs` 继续使用 C# LSP。XAML 控件、绑定和事件的语义补全及跳转需要额外的语言支持。

### Markdown

- 打开 Markdown 文件后，`:MarkdownPreviewToggle` 切换浏览器预览。[render-markdown.lua](lua/plugins/render-markdown.lua) 控制 Neovim 窗口里的渲染，[markdown-preview.lua](lua/plugins/markdown-preview.lua) 控制浏览器预览。
- 这里使用 Node.js 和 PATH 中的 `yarn.cmd`。由于上游预编译安装在我的 Windows 环境里曾失败，构建改为在插件的 `app` 目录运行 `yarn install --frozen-lockfile`，沿用上游的锁文件。构建失败会显示在 Lazy 里。处理好依赖后，可运行 `:Lazy build markdown-preview.nvim` 重试。

### LaTeX

- 安装 TeX 发行版和所需的编译工具，例如 `latexmk`。在 [paths.lua](lua/custom/paths.lua) 填写 `SumatraPDF.exe` 的完整路径。打开 `.tex` 后可用 `:VimtexCompile` 编译，用 `:VimtexView` 从源文件定位到 PDF。
- [vimtex.lua](lua/plugins/vimtex.lua) 目前让 VimTeX 打开 TeX 文件时才加载。如果需要从 SumatraPDF 跳回源文件，先删掉本地的 `lazy = true` 和 `ft = "tex"`，恢复 TeX extra 的默认加载方式，再按 VimTeX 文档配置 SumatraPDF 的反向搜索命令。

## 按需修改

| 想改什么 | 从哪里开始 |
| --- | --- |
| 启用或停用某种语言、调试或编辑功能 | 用 `:LazyExtras` 切换。启用列表保存在 [lazyvim.json](lazyvim.json)。停用 extra 时也检查 [lua/plugins](lua/plugins) 里的对应配置，因为部分本地配置会独立声明插件 |
| 改主题、折行、Shell 或文件类型识别 | [lua/config/options.lua](lua/config/options.lua) 和对应的主题配置 |
| 改快捷键 | 通用映射看 [lua/config/keymaps.lua](lua/config/keymaps.lua)。插件自己的映射在 [lua/plugins](lua/plugins) 各自的文件里 |
| 改某种语言的缩进或拼写 | 编辑 [after/ftplugin](after/ftplugin) 下对应文件。多种语言共用的缩进逻辑在 [lua/custom/editor.lua](lua/custom/editor.lua) |
| 改 JDK、PDF 阅读器或输入法 | JDK 和 PDF 阅读器路径看 [lua/custom/paths.lua](lua/custom/paths.lua)。输入法命令、布局编号和触发事件看 [im-select.lua](lua/plugins/im-select.lua) |
| 更新插件或语言工具 | `:Lazy update` 更新插件，[lazy-lock.json](lazy-lock.json) 记录插件提交。 `:MasonUpdate` 刷新工具索引，在 `:Mason` 面板按需更新工具 |

排查 Windows 上的 PATH 时，先在新开的终端里运行 `Get-Command <命令名>`，再在 Neovim 内运行 `:echo exepath('命令名')`。如果 Mason 报错，先看 `:MasonLog` 中的下载地址和退出信息。上游地址返回 404 时，重复强制安装会继续请求同一个地址。
