# ============================================================================
# 40-functions.zsh —— 载入 functions/*.zsh
# 新增自定义函数时，在 functions/ 里放一个 .zsh 文件即可，无需改这里
# ============================================================================

typeset -ga fpath=("$ZSH_CONFIG_DIR/functions" $fpath)

for _fn in "$ZSH_CONFIG_DIR"/functions/*.zsh(N); do
  source "$_fn"
done
unset _fn
