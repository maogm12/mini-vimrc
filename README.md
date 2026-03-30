# Mini Vimrc

一个极简、高性能且无插件的 Vim 配置文件。本项目参考了 [wklken/vim-for-server](https://github.com/wklken/vim-for-server) 的核心逻辑，移除了所有文件类型相关的复杂脚本，仅保留最核心的编辑器增强功能。

非常适合在服务器环境、Docker 容器或追求极致响应速度的本地环境中使用。

## 特性

- **零插件依赖**：纯粹的 `.vimrc` 单文件配置，开箱即用。
- **操作增强**：
    - 使用 `,` 作为 Leader 键。
    - `kj` 快速退出插入模式（替代 Esc）。
    - 窗口跳转简化（Ctrl + h/j/k/l）。
    - 缩进调整后自动保持选中状态。
- **视觉优化**：
    - 开启语法高亮、行号、光标行/列高亮。
    - 搜索结果自动居中，并支持 `ignorecase` 和 `smartcase`。
    - 状态栏增强，显示文件路径、编码和位置信息。
- **现代化配置**：
    - 开启鼠标支持 (`set mouse=a`)。
    - 允许切换未保存的 Buffer (`set hidden`)。
    - 优化大文件和宏执行性能。

## 安装步骤

在安装前，建议先备份您现有的 `.vimrc` 文件：
```bash
cp ~/.vimrc ~/.vimrc.bak
```

### 方式一：一键快速安装 (推荐)

如果您在联网环境下，可以直接使用 `curl` 下载并应用：

```bash
curl -o ~/.vimrc https://raw.githubusercontent.com/maogm12/mini-vimrc/main/vimrc
```

### 方式二：手动安装

1. 克隆本仓库：
   ```bash
   git clone https://github.com/maogm12/mini-vimrc.git
   ```
2. 创建符号链接（推荐）或直接复制：
   ```bash
   ln -sf ~/mini-vimrc/vimrc ~/.vimrc
   ```

### 方式三：直接复制

如果环境受限，可以直接复制本仓库中 `vimrc` 的内容，手动粘贴到服务器的 `~/.vimrc` 文件中。

## 常用快捷键

| 快捷键 | 功能 |
| :--- | :--- |
| `Space` | **开启向后搜索 (/)** |
| `,w` | 快速保存 |
| `,q` | 快速退出窗口 |
| `,/` | 取消搜索高亮 |
| `,sa` | 全选所有文本 |
| `,zz` | 切换代码折叠 (zi) |
| `;` | 进入命令行模式 (替代 :) |
| `H` / `L` | 跳转至行首 / 行尾 |
| `F2` | 切换行号显示 |
| `F3` | 切换不可见字符显示 (Tab/空格) |
| `F4` | 切换自动换行 |
| `F6` | 切换语法高亮 (Syntax) |

## 许可证

MIT License
