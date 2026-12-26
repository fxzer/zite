# Changelog

All notable user-facing changes to Zite are listed here, newest first.

## Unreleased

- Clearer message in Agent Chat when an agent isn't installed.

## 1.10.0 - 2026-12-26

集中吸收 Zed 上游与 GPUI 精选的 82 个非 AI 改进（包含内存泄漏清理、每窗口无锁字形缓存、安全加固、关键依赖升级及多项实用交互增强）。

### 新功能与体验优化

- **单文件 Git Diff 视图与权限诊断**：支持在单文件 Diff 视图中切换查看暂存 / 未暂存变更并新增 Diff 基准选择器（#61507）；细化 Git 仓库权限诊断，不再将所有 Git 失败误报为 dubious ownership（#67538）。
- **终端与搜索增强**：终端右键菜单与命令面板新增「在编辑器中打开输出」与「在编辑器中打开所选内容」（#67744），支持鼠标模式下悬停高亮终端链接（#67319）；新增 `search.focus_results_on_confirm` 配置控制确认搜索后焦点行为（#61196）。
- **Markdown 预览与语言体验**：Markdown 预览主题覆盖全部正文元素、滚动条与复制按钮（#67779）；LSP 支持预选补全项（#67801）及 `gopls` 语义修饰符声明（#68178）；C/C++ 补全改为名称优先并完善内置类型函数式强转高亮（#68215、#66919）；SSH 远程连接支持解析 `-L` 端口转发参数（#68005）。
- **中文界面补全**：补齐新增终端动作、搜索设置项与 Git 视图的全部简体中文词条，通过 `i18n` 全量本地化校验。

### 性能与内存优化

- **GPUI 渲染与文本缓存**：移植每窗口无锁字形缓存 `WindowGlyphCache` 与全 5 渲染后端（Metal / WGPU / DirectX / Headless / Test）Atlas 失效通知（#67917）；限制文本排版、换行与字形缓存空闲占用并按字体代际精准失效（gpui#767）；跳过完全裁切图片的 Atlas 上传（gpui#688）及 macOS 冗余 `cursorUpdate:`（gpui#863）。
- **数据结构与热路径零分配**：优化 `sum_tree`（gpui#1127 至 #1131）、`rope`、`text::Locator`、`DisplayMap`、`sqlez` 与 `time_format` 热点路径，支持后台并行编译 tree-sitter 查询并修复状态 Toast、终端、编辑器、LSP 与 `NSAttributedString`（gpui#959）等多处内存泄漏（#67907、#67876、#67908、#68016、#67805、#67815、#67822、#67826、#67877、#67818、#67817、#67813、#67720、#67804、#67810、#67896、#67844、#68221、#67843、#67733）。

### 安全加固与依赖升级

- **输入与路径安全防护**：拦截 `-` 开头的 Git 分支 / revision 参数注入并解码提交 URL 中的百分号（#68119、#68123、#68130）；校验 SSH SFTP 上传路径与扩展压缩包路径防穿越（#68137）；Markdown 预览打开链接与图片回退前强制校验工作区信任状态（#68065）。
- **资源上限与加密升级**：限制本地图片读取（128 MiB）、远程图片拉取（32 MiB / 60s 超时，#68008）及单帧 RPC zstd 解压上限（32 MiB，#68237）；升级 `rsa` 至 `0.10.0` 并移除 PKCS#1 v1.5 回退（#67872、#68259），同步升级 `tree-sitter 0.28.0`（#68294）、`chacha20 0.10.2`（#68076）与 `wasmtime 48.0.12`（#67985）。

### Bug 修复与稳定性

- **macOS / 跨平台体验**：修复 macOS 中文输入法下非组字期 `Option` 快捷键被吞的问题（gpui#511），同步吸收 Wayland、Windows 标题栏/系统设置及编辑器、调试器、LSP、SSH 重连与剪贴板等 29 项核心修复（#68179、#68028、#67248、#61894、#68170、#67882、#68340、#68373、#66887、#68309、#67848、#67871、#67364、#60933、#67866、#67870、#67831、#67975、#68085、#68189、#68111、#66511、#56000、#67754、#68347、#67336、#67630、#67417、#61368）。

## 1.9.1 - 2026-12-04

汇总近两周（`v1.7.0` 以来，对齐 Zed 上游至 `0df3247a97`）吸收的新增特性、性能内存优化与 Bug 修复（已过滤剔除所有 AI / Agent / 云端协同 / Telemetry 相关变更，并包含 `1.9.0` 全部内容及 Windows CLI 构建修复）。

### 新功能与体验优化

- **macOS 文件树 Quick Look**：项目面板支持通过空格或右键「快速查看」调用系统原生预览，同时保留原有「显示简介」（#67202）。
- **主题对比按钮**：主题/图标选择器底部新增「对比」按钮，按住可实时对比切换前的主题效果（#67513）；设置配置选择器新增已停用项提示（#67511）。
- **路径与搜索增强**：打开路径提示器支持 `./`、`../` 相对路径检索（#57638）；文件查找器按目录匹配时跳过当前文件（#67393）；在 Diff 视图选中内容后打开项目搜索可自动填入检索词（#67732）。
- **编辑与 Git 交互**：Diff Hunk 悬浮操作栏自动避开当前光标行（#67752）；支持仅关闭多缓冲区而不连带关闭原文件（#67383）；Markdown 代码块三击整行选中（#67392）；Git 面板统一推送 PR 链接、保留历史选中提交并优化折叠标题间距，macOS 内置 Git 升级至 2.56.1（#66408、#63322、#67388、#67264）。
- **语言与中文界面**：完善 Python 语法注入、vtsls 配置与调试器父子会话生命周期（#67625、#67428、#67657）；补全简体中文词条与命令映射，通过全量本地化校验。

### 性能与内存优化

- **UI 渲染与排版**：`gpui` 碰撞/边界树重构为自平衡分页 SoA SIMD 结构（#67446）；macOS 文本系统新增 `sized_fonts` 缓存与基于 anchor 的字形定位（#67600、#67667）；动画步进帧渲染与加载图标降频，移除 GPUI 实体借用多余 `.unwrap()`（#67261、#67371、#67361）。
- **目录索引与数据结构**：`worktree::PathEntry` 单项内存由 40B 缩减至 32B，缩短目录扫描持锁时间（#67572、#67226）；优化文件监控祖先路径匹配、多文件 `MultiBuffer` 边界遍历、`RelPath` XOR 比较、`sum_tree` 就地插入及 `rope` 首尾锚点零遍历解析（#67293、#67424、#67122、#67332、#67374、#67280）。
- **编辑器、Git 与终端**：大型 `MultiBuffer` 缓存 JSX 自动闭合缓冲集合（#67584）；Prepaint、断点与书签渲染复用显示快照并空集早退（#67612、#67673）；多光标渲染加速（#67508、#67549、#67795）；多文件 Git Diff 基准合并单进程批量加载（#67026）；终端缓存颜色对比度检查并将 Tab 渲染为空格（#67254、#67471）。

### Bug 修复与稳定性

- **高版本数据库防损降级**：打开由更高版本迁移过的数据库时自动识别并安全降级为只读内存库，提示用户更新并避免破坏原数据库文件（#67494）。
- **崩溃与越界防护**：修复分栏 Diff 移至新窗口崩溃（#67128）、GPUI 动画链变短越界 Panic（#67377）、`settings_json` 删除首数组元素崩溃及深层短键覆盖异常（#67581、#67678）、`gpui_wgpu` 显存 OOM 保护（#67655）、按 grapheme 边界安全截断文本（#66282）与零值哈希一致性（#67346）。
- **LSP 与语言服务**：修复重启语言服务器后 Inlay Hints 重复显示（#67265）；终止 `call_hierarchy` 在服务端 progress 后的无限请求循环（#67266）；工作区根目录移动后自动重开 LSP 缓冲区（#67329）；`on-type formatting`（如 YAML `- `）恢复右偏光标（#67710）。
- **面板、文件系统与远程**：修复透明主题 sticky-scroll 半滚动头部重绘穿透（#55076）、`tab switcher` 多缓冲同文件去重遗漏（#67464）、大纲面板后加载符号默认展开深度不生效（#67516）、Tooltip 滚动偏移（#66681）、系统窗口 Tab 组同步（#66556）、FIFO 特殊文件阻塞扫描器与 Git 任务（#67356）、`piper` 文件写入截断（#67160）及 SSH 远端二进制版本探测（#67751），以及搜索替换、GitLab、终端、`outline` 与 `settings` 等交互修复（#67470、#67493、#67431、#67389、#67784、#67767、#66816、#67607、#67626、#67121）。
- **Windows 构建与 CI 引擎**：修复 `crates/cli/src/main.rs` 中 `mod windows` 前多余的 `#[cfg(target_os = "linux")]` 导致的 Windows CLI 编译失败；全量升级 GitHub Actions 至原生 Node.js 24 运行时。

## 1.1.16 - 2026-11-02

- Fix debug session picker overlapping the panel's tabs.
- Switching projects from the top-left menu keeps the previous projects open in the background.
- Easy switching between multiple open projects in a window.
- Open projects in the project menu show a dot while an agent is working or needs you.
- Clicking an agent notification switches to that chat's project.

## 1.1.15 - 2026-10-31

- Fixed Zite started from Raycast still getting Raycast's env in its shell.

## 1.1.14 - 2026-10-31

- Fixed the agent chat box jumping between one and two lines.
- Lines starting with `>` in agent chat messages now render as quotes on send.
- Forked chats are now numbered for distinction.
- Fixed projects opened from Raycast inheriting the launcher's env in their terminals.
- Fixed GPT-6.1-Sol missing from the Codex model list.

## 1.1.13 - 2026-10-28

- Subagents running in the background can now be expanded and observed via the background task indicator.
- On WSL2, Zite can now use the GPU when started with `WGPU_ALLOW_UNDERLYING_NONCOMPLIANT_ADAPTER=1`.
- In agent chat, SVG, BMP and TIFF files are now added as file references instead of being turned into PNG attachments.
- Added syntax highlighting for XML and SVG files.

## 1.1.12 - 2026-10-26

- Add support for Simplified Chinese (Preview).
- Cancelled messages in older Codex chats no longer offer Edit.
- Fixed agent chats with generated images jumping while you scroll.

## 1.1.11 - 2026-10-26

- You can now save important messages in agent chats for later.
- Zite Dark has a new solid look with softer colors. Previous Zite Dark is now `Zite Dark Translucent`.
- Typing `@` in an agent chat now shows more relevant file suggestions.
- Images in agent chats can now be downloaded.
- Fixed Perso-Arabic script and other text with raised or lowered letters looking scrambled on macOS.
- Cancelled messages can be edited and sent again, as long as the agent didn't make any changes.
- Line breaks in agent replies now show as written instead of running lines together.

## 1.1.10 - 2026-10-24

- Agent CLIs are now kept up to date by Zite.
- Agent chats are now restored on restart.
- Typing `@` in an agent chat now lists project's files right away.
- Typing `$` in a Claude Code chat now lists skills instead of only listing them on `/`.
- Files, commands and skills picked from the chat box menus show up as badges instead of plain text.
- Removed running shell commands by starting an agent chat message with `!`.
- Removed the checkout and branch picker from under the agent chat input.

## 1.1.9 - 2026-10-24

- Start a message with `!` in an agent chat to run it as a shell command.
- Images can now be dragged onto Zite's dock icon and dropped into one of its windows on macOS.
- Changing the permission mode now applies to the turn immediately instead of on the next message.
- Fixed long permission prompts pushing the Allow and Deny buttons off screen.
- Subagents and files referred in agent chats now open in a side pane instead of a new tab.
- The cursor in the agent chat box is thinner.

## 1.1.8 - 2026-10-20

- Fixed "Dock Right" not moving the agent panel.

## 1.1.7 - 2026-10-15

- Fixed Codex bundled with the ChatGPT desktop app not found.
- Chats can now be renamed from their tabs.
- Tables in agent replies can be copied as markdown.
- Fixed Claude Code chats that seemed stuck.
- OpenCode chats now pick up the name OpenCode gives them.

## 1.1.6 - 2026-10-11

- Added "Pull From" to the Git sync menu, so you can pull any branch from any remote.
- Fixed the Git sync button spinning forever after closing the remote picker.
- Update the source address for auto-updates.

## 1.1.5 - 2026-10-09

- Fixed Codex computer use being blocked.
- Claude Code chats can now use your Chrome browser through the Claude in Chrome extension.
- Opening an empty folder in the file tree now shows an "Empty" line under it.
- Claude Code skills in the chat's / menu now have their own icon, so they're easy to tell apart from commands.
- Added an Enable Agent Chat setting. Turn it off to hide the agent panel and everything agent-releated.
- Added more configuration options for agent chats to Settings.
- Zite now asks before quitting or restarting while an agent is working.
- Added "Continue Saved Chat" to the new chat menu, which picks up a chat you started in a CLI.
- Added settings to hide Claude Code, Codex or OpenCode from the new chat menu.
- Desktop notifications for agent chats are now off by default. On macOS, turning them on opens system preferences to allow Zite's notifications.
- Removed Claude Code's settings and info commands like /model, /usage and /context from the chat's / menu.


## 1.1.4 - 2026-10-08

- Made the time on agent chats in the sidebar easier to read.
- Fixed error and warning popups in the editor being see-through and hard to read in Zite Dark.
- Cleaned up the context menu options in the agent chat sidebar.
- Forked chats now continue from a real copy of the agent's own session.
- User messages in agent chats can now be selected and copied in part.
- Fixed open files sometimes not coming back when reopening a project.

## 1.1.3 - 2026-10-06

- Support for Intel Macs.
- Fixed subagent tabs not showing the working indicator while a background subagent was still running.
- Hovering the running command or agent indicator under the chat box now shows what's running in a tooltip.
- The title bar and status bar in Zite Dark now have the same tint as the panels.
- Fixed the working indicator in agent chats not coming back when the agent picks up again after a background process finishes.
- Agent Chat now supports OpenCode.
- The line number gutter is more compact.
- The activity bar can sit on the right side of the window. Set it with `activity_bar.position` or in Settings.
- A little more space between the activity bar icons.
- Activity bar icons now follow the UI font size by default.
- Fixed the side panel jumping wider when you start resizing it.
- Users can now choose permission modes from the model picker.
- Improve Zite Light's interface colors.

## 1.1.2 - 2026-10-05

- Fixed images dropped onto an agent chat opening in a preview instead of being attached.
- When an agent is waiting on a background command or subagent, the bar under the chat box shows what's running and for how long.
- Search inside an open agent chat with the Find bar (Cmd-F, or Ctrl-F on Windows and Linux).
- Fixed macOS asking Zite for access to Desktop, Documents and Photos when agent chat looked up the available models.
- Fixed the tab and the split and zoom buttons flickering after clicking into a chat message and scrolling away from it.
- Fixed empty thought blocks in agent chats.
- Thoughts in agent chats stay collapsed until you open them.
- Claude models now use their largest context window by default, and Zite picks up the available sizes from Claude Code.
- Agent notifications now use the system's native notifications.
- In the model picker, effort is set with a slider and context window show every choice as a button.
- Fixed the dark bar that showed at the top of the file tree when scrolling in Zite themes.
- The sidebar, activity bar and tab bar in Zite Light now have solid colors.
- Fixed the context window and plan usage popups in agent chats staying open when clicking elsewhere.
- Removed the options menu from the top of the agent chat sidebar.
- Agent chats in the sidebar no longer repeat the project name on every row, so the list is shorter and easier to scan.
- The agent chat sidebar now uses the same background as the other panels in every theme.

## 1.1.1 - 2026-10-05

- `/compact` and other slash commands now work mid-conversation in Claude chats.
- The chat shows "Compacting conversation…" while the agent compacts and the context ring updates right after.
- Long agent chats scroll smoothly and typing in the chat box feels instant, since only the messages on screen are drawn.
- Fixed a black bar at the top of the file tree when scrolling with the Zite themes.
- Fixed text in the chat box being hard to read after switching between Zite Dark and Zite Light.

## 1.1.0 - 2026-10-04

- The activity bar's icon size is now configurable in settings and via the `activity_bar.icon_size` property.
- New Zite Light and Zite Dark themes.
- Symbols is the new default icon theme.
- Geist is the new interface font, and JetBrains Mono is the new code font.
- Redesigned tabs.
- New Agent Chat panel in the activity bar. Chat with Claude Code or Codex using the CLIs you already have installed and signed in; no API keys needed.
- Agent chats support slash commands, `@` file mentions and `$` skills, with a menu that completes them as you type.
- Attach images to a message by pasting, dropping or using the paperclip button.
- The chat sidebar has pins, custom sections, an archive, search and grouping by project. Chats can be forked, and side chats open next to the main one.
- Zite can play a sound and show a notification when the agent finishes, needs your input or hits an error.
- Voice dictation in the chat box, using a local speech model that downloads on first use.
- New Agent Chat page in settings.
- Idle windows on macOS stop redrawing until something changes, which saves power.
- Fixed some list scrolling glitches and images that were sized wrongly in some layouts.

## 1.0.10 - 2026-09-26

- Project search uses much less memory. Files in the results are only parsed for syntax highlighting once they're shown on screen.
- Breadcrumbs and sticky headers fill in as soon as a newly opened file finishes parsing, instead of waiting for the cursor to move.
- Selected files in lists like the project panel stand out more in the Catppuccin themes.
- Fixed a crash when uninstalling an extension whose theme has the same name as a built-in theme.
- Opening a result from the search panel highlights the matches in that file the same way in-file search does.
- Fixed cursor and scroll positions sometimes not being saved for files that were just opened.

## 1.0.9 - 2026-09-20

- Files copied in the project panel can now be pasted into another Zite window or into other apps.
- Closing the last tab keeps the window open by default.
- The project panel context menu has a Get Info item (Properties on Windows and Linux) that shows a file or folder's path, size, created and modified dates, and permissions.
- Removed the bundled Ayu and Gruvbox themes.

## 1.0.8 - 2026-09-12

- Material Icon Theme is now the default icon theme, with light and dark variants that follow the theme mode.
- Synced with Zed 1.19.2: multi-select in the Git panel, automatic language detection for untitled buffers, project search on type, recency-sorted command palette, the `reveal_if_open` setting, and many fixes.
- Removed "Delete Permanently" from the project panel context menu. Delete always moves to the Trash.
- Right-clicking the empty space below the file tree now opens the context menu.
- Tabs for files that no longer exist show "File not found. It was deleted or moved." without offering to recreate the file.
- Release builds compile every crate as a single codegen unit again for better runtime performance.

## 1.0.7 - 2026-09-11

- Files that were deleted while Zite was closed reopen as strikethrough tabs with a "file not found" message instead of a blank editor.
- Tabs show the file's icon before its name.
- The project panel's Delete action moves files to the Trash, with a separate Delete Permanently option.
- Activity bar icons match VS Code's, with more vertical spacing, and all left-dock panels share one width.
- Search moved into its own panel, and activity bar items can be reordered.
- The file tree scrolls a little past its last entry.
