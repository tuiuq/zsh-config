# ============================================================================
# 10-history.zsh —— 历史记录（改放 XDG_STATE_HOME，避免污染 $HOME）
# ============================================================================

typeset -g HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
[[ -d ${HISTFILE:h} ]] || mkdir -p "${HISTFILE:h}"

HISTSIZE=10000
SAVEHIST=10000

setopt append_history        # 追加写入而不是覆盖
setopt inc_append_history    # 命令一执行就落盘，崩溃也不丢
setopt share_history         # 多窗口/多会话实时共享
setopt hist_ignore_space     # 以空格开头的命令不记录（临时敏感命令）
setopt hist_ignore_all_dups  # 全局去重
setopt hist_save_no_dups     # 写盘时再去重一次
setopt hist_reduce_blanks    # 压缩多余空格
setopt extended_history      # 记录时间戳与耗时
