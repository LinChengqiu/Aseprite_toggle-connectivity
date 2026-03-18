# Toggle Pixel Connectivity

一个用于 Aseprite 的小扩展，用来快速切换 **像素连接方式**，在 **4 邻法** 和
**8 邻法** 之间来回切换。

A small extension for Aseprite to quickly toggle **Pixel Connectivity** between
**4-connected** and **8-connected**.

适用于需要频繁切换连通判定的场景，例如：

Useful for workflows that frequently switch connectivity behavior in tools such
as:

- 油漆桶 / Paint Bucket
- 魔棒 / Magic Wand

---

## 功能 / Features

- 在 **4 邻法** 和 **8 邻法** 之间切换  
  Toggle between **4-connected** and **8-connected**
- 作为 Aseprite 命令注册  
  Registered as an Aseprite command
- 支持在 **Keyboard Shortcuts** 中自行绑定快捷键  
  Supports custom shortcut binding in **Keyboard Shortcuts**
- 切换后显示当前模式提示  
  Shows a small message after switching

---

## 文件结构 / File Structure

```text
toggle-connectivity/
├─ package.json
├─ extension.lua
├─ README.md
└─ LICENSE
```

---

## 安装方式 / Installation

### 中文

1. 打开 **Aseprite**
2. 进入：

   `Edit > Preferences > Extensions`

3. 点击 **Open Folder**
4. 将整个 `toggle-connectivity` 文件夹复制到扩展目录中
5. 重启 Aseprite

### English

1. Open **Aseprite**
2. Go to:

   `Edit > Preferences > Extensions`

3. Click **Open Folder**
4. Copy the entire `toggle-connectivity` folder into the extensions directory
5. Restart Aseprite

---

## 快捷键设置 / Shortcut Setup

### 中文

重启 Aseprite 后：

1. 打开：

   `Edit > Keyboard Shortcuts`

2. 搜索：

   `Toggle Pixel Connectivity`

3. 给这个命令绑定你自己习惯的快捷键

这个扩展本身不会写死快捷键，所以你可以自由设置成自己最顺手的按键。

### English

After restarting Aseprite:

1. Open:

   `Edit > Keyboard Shortcuts`

2. Search for:

   `Toggle Pixel Connectivity`

3. Bind it to any shortcut key you prefer

This extension does not hardcode a shortcut, so you can freely choose your own
preferred key.

---

## 使用方式 / Usage

### 中文

1. 打开任意一个 sprite
2. 切换到相关工具，例如：
   - 油漆桶
   - 魔棒
3. 按下你设置好的快捷键
4. 扩展会在以下两种模式之间切换：
   - 4 邻法
   - 8 邻法
5. 切换后会显示一个简短提示，告诉你当前模式

### English

1. Open any sprite
2. Switch to a related tool, such as:
   - Paint Bucket
   - Magic Wand
3. Press your assigned shortcut
4. The extension will toggle between:
   - 4-connected
   - 8-connected
5. A short on-screen message will appear to show the current mode

---

## 推荐快捷键 / Recommended Shortcut Keys

### 中文

因为这个扩展把快捷键交给你自己设置，所以你可以按自己的习惯选择。

可以优先尝试这些按键：

- `` ` ``
- `\`
- `Tab`
- `F1`
- 鼠标侧键映射后的按键

建议选择一个：

- 单键容易按
- 容易记住
- 不容易和现有绘图快捷键冲突

### English

Because this extension leaves shortcut assignment up to you, you can choose any
key that fits your workflow.

Possible options:

- `` ` ``
- `\`
- `Tab`
- `F1`
- A mouse side button mapped to a keyboard key

It is recommended to choose a shortcut that is:

- easy to press
- easy to remember
- unlikely to conflict with your existing drawing shortcuts

---

## 适用工具 / Supported Tools

### 中文

当前脚本主要适用于带有 `floodfill.pixel_connectivity` 配置的工具。

通常建议在以下工具中使用：

- 油漆桶
- 魔棒

如果当前工具不支持该设置，扩展会弹出提示信息。

### English

This script is intended for tools that use the `floodfill.pixel_connectivity`
preference.

Recommended tools:

- Paint Bucket
- Magic Wand

If the current tool does not support this setting, the extension will show a
warning message.

---

## 工作原理 / How It Works

### 中文

脚本会读取当前工具的偏好设置，并在以下两种模式之间切换：

- `4-connected`
- `8-connected`

本质上是修改当前工具中的 `floodfill.pixel_connectivity` 值。

### English

The script reads the preference of the current tool and toggles between:

- `4-connected`
- `8-connected`

Internally, it changes the current tool's `floodfill.pixel_connectivity` value.

---

## 注意事项 / Notes

### 中文

- 请先打开一个 sprite 再使用命令
- 建议先切到油漆桶或魔棒再切换
- 如果当前工具没有对应配置，扩展会弹出提示
- 快捷键需要你自己在 Aseprite 中手动绑定

### English

- Please open a sprite before using the command
- It is recommended to switch to Paint Bucket or Magic Wand first
- If the current tool does not support this setting, the extension will show a
  message
- Shortcut binding must be configured manually in Aseprite
