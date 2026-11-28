# ============================================================================
# 00-env.zsh —— 交互式环境变量与 PATH
# ============================================================================

export PAGER="${PAGER:-less}"
export LESS='-R -F -X'
export MANPAGER='less -R'

# 去重并按优先级追加本地可执行目录
typeset -U path
for _d in "$HOME/.local/bin" "$HOME/.cargo/bin" "$HOME/go/bin"; do
  [[ -d $_d ]] && path=($_d $path)
done
unset _d

# 让 man 也能找到新装的东西（可选，几乎无开销）
[[ -d "$HOME/.local/share/man" ]] && manpath=("$HOME/.local/share/man" $manpath)
