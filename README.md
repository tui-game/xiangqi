# 终端中国象棋 (Terminal Xiangqi)

跨平台（**Windows / macOS / Linux**）免依赖全屏终端**中国象棋**，支持完整竞技规则、中文纵线记谱（`炮二平五`、`马8进7`）、Alpha-Beta 智能 AI 与**双人局域网/联机对弈**。

<p align="center">
  <img src="assets/demo.gif" alt="终端中国象棋实机演示（落子记谱 / 老板键 / 经典红木主题 / 联机棋室）" width="880" />
</p>

| 摸鱼暗黑主题（默认） | 经典红木棋盘 (`--theme classic`) | 一键老板键 (`B` / `Tab`) |
| :---: | :---: | :---: |
| ![摸鱼暗黑主题](assets/stealth.png) | ![经典红木棋盘](assets/classic.png) | ![老板键伪装界面](assets/boss.png) |

- **开箱即用**：原生编译独立可执行文件，**无需安装 Python 或任何运行环境**，自带跨平台木质落子音效。
- **跨网在线 & 局域网对弈**：支持 **公网 6 位房间码约棋**（`xq --online`，通过 `tui-game.me` 跨网直连，支持随机匹配与房间列表）以及 **局域网自动发现**（`--lan`）、一键互换红黑先后手与断线 AI 自动接管。
- **摸鱼友好**：默认启用低调暗黑终端主题（透明融入终端底色，远看像 `lazygit` / `k9s`），内置一键**老板键**（联机等待对手思考时也可秒切，切回自动同步最新棋局）。

---

## 快速安装

### 一键安装（推荐）

- **macOS / Linux**：
  ```bash
  curl -fsSL https://raw.githubusercontent.com/tui-game/xiangqi/main/install.sh | bash
  ```

- **Windows（PowerShell，推荐使用 Windows Terminal）**：
  ```powershell
  irm https://raw.githubusercontent.com/tui-game/xiangqi/main/install.ps1 | iex
  ```

### 手动下载

前往 [**Releases 页面**](https://github.com/tui-game/xiangqi/releases/latest) 下载对应系统的压缩包，解压后运行 `xq`（Windows 为 `xq.exe`）：

| 平台 | 文件名 | 说明 |
| --- | --- | --- |
| Windows (x64) | `xq-windows-x64.zip` | 推荐使用 Windows Terminal (`wt`) 运行 `xq.exe` |
| macOS (Apple Silicon M1/M2/M3/M4) | `xq-macos-arm64.tar.gz` | 手动解压如被系统拦截可执行 `xattr -d com.apple.quarantine ./xq` |
| macOS (Intel) | `xq-macos-x64.tar.gz` | 手动解压如被系统拦截可执行 `xattr -d com.apple.quarantine ./xq` |
| Linux (x64) | `xq-linux-x64.tar.gz` | 解压后直接运行 `./xq` |

---

## 怎么玩

### 1. 公网在线约棋（跨网直连 `tui-game.me`，无需公网 IP）

任意网络的两位棋友均可直接跨网楚河汉界对弈（大厅内按 `X` 互换红黑先后手）：

```bash
# 1. 创建公网棋室（自动生成 6 位房间码，例如 482913，发给好友即可）
xq --online --name 张三

# 2. 好友输入 6 位房间码直接入座
xq --online 482913 --name 李四

# 3. 快速匹配（自动加入公开棋室，没有则自动建房等待对手）
xq --online quick --name 王五

# 4. 查看当前所有等待中的公开棋室列表
xq --online list
```

> 默认连接官方联机服 `wss://tui-game.me/ws/xq`；也支持 `--server wss://你的域名/ws/xq` 或环境变量 `XQ_SERVER` 连接自建多房间大厅（`xq --hub`）。

### 2. 局域网 / 自建服务器对弈

1. **房主开棋室**：
   ```bash
   xq --host --name 张三
   ```
   大厅会展示本机局域网地址与加入命令；按 `X` 可互换红黑先后手，按 `Enter` 开始对弈（对方未加入时也可直接由 AI 补位开局）。

2. **同局域网棋友自动发现加入**：
   ```bash
   xq --lan --name 李四
   ```

3. **指定 IP 加入（局域网 / Tailscale / ZeroTier / 独立服均适用）**：
   ```bash
   xq --join 192.168.1.100 --name 李四
   # 指定非默认端口：
   xq --join 192.168.1.100:19890 --name 李四
   ```

4. **自建单房间 / 多房间大厅服务器**：
   ```bash
   xq --server-only --port 19890   # 单房间 TCP 服
   xq --hub --port 19890           # 多房间 WebSocket 大厅服（支持 6 位房间码与 /api/stats）
   ```

> **端口提示**：局域网对弈使用 `TCP 19890`（可用 `--port` 自定义），自动发现使用 `UDP 19891`；公网 `--online` 走标准 `443 (WSS)` 端口，无需额外开防火墙端口。

### 3. 单机人机 / 本地双人 / 残局

```bash
# 默认：低调摸鱼暗黑主题 + 执红对阵进阶 AI
xq

# 经典红木棋盘高对比主题
xq --theme classic

# 执黑后手（自动翻转棋盘）+ 大师级 AI（easy / medium / hard）
xq --side black --level hard

# 本地双人对战
xq --pvp

# 打字记谱模式（支持 炮二平五 / 马8进7 / h2e2）
xq --text

# 载入自定义 FEN 残局挑战
xq --fen "4k4/9/4R4/9/9/9/9/9/4r4/4K4 w - - 0 1"

# 观战模式（双 AI 自动对弈）
xq --auto --speed 0.4
```

---

## 交互快捷键

| 按键 | 功能 |
| --- | --- |
| `↑` `↓` `←` `→` | 移动棋盘光标 |
| `Space` / `Enter` | 选中棋子 / 落子（选中后自动高亮全部合法落点） |
| `Esc` / `C` | 取消当前选子 |
| `U` | **悔棋**（单机人机/本地双人模式） |
| `H` | **智能提示**（AI 推荐最佳着法并定位光标，按回车可直接落子） |
| `F` | 翻转棋盘视角（红在下 ↔ 黑在下） |
| `D` | 切换 AI 难度（入门 ↔ 进阶 ↔ 大师，单机模式） |
| `X` | 互换红黑先后手（联机大厅房主可用） |
| `R` | 投子认输 |
| `B` / `Tab` | **老板键**（瞬间静音并切换为假集群监控/构建日志界面，按任意键秒回棋局） |
| `S` | 开启 / 静音音效（也可用 `--mute` 启动静音） |
| `V` | 实时切换配色（摸鱼暗黑 ↔ 经典红木棋盘） |
| `T` | 切换方向键光标模式 / 打字记谱模式（单机模式） |
| `Q` | 退出游戏 / 离开棋室 |

---

## 常见问题

- **Windows 终端显示错位或无颜色？** 请使用 **Windows Terminal**（Win11 自带），推荐窗口尺寸不小于 92×28。
- **macOS 提示“无法验证开发者”？** 使用上方一键安装脚本会自动处理；手动解压请执行 `xattr -d com.apple.quarantine ./xq`。
- **如何卸载？** macOS/Linux 删除 `~/.local/bin/xq`，Windows 删除 `%LOCALAPPDATA%\xq` 目录即可。

---

## 许可证

- **游戏本体与预编译程序（Releases 中的 `xq` / `xq.exe`）**：免费闭源许可（Copyright © 2026 `tui-game`，All Rights Reserved）。仅供个人免费非商业使用，未经书面授权禁止商用、二次分发或逆向反编译。
- **安装脚本（`install.sh`、`install.ps1`）**：遵循 **MIT License**，可自由查阅、修改与分发。

完整条款请参阅 [LICENSE](LICENSE)。
