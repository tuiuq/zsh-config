# ============================================================================
# ~/.config/zsh/.zshenv
# 所有 zsh（含非交互脚本）都会读取 → 必须轻量、无输出、无副作用
# ============================================================================

# XDG 基础目录
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

# 默认编辑器 / 语言
export EDITOR="${EDITOR:-nvim}"
export VISUAL="$EDITOR"
export LANG="${LANG:-en_US.UTF-8}"

# 固定 ZDOTDIR，保证嵌套 zsh / tmux / 子进程都走 ~/.config/zsh
export ZDOTDIR="${ZDOTDIR:-$XDG_CONFIG_HOME/zsh}"
