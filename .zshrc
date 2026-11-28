# ============================================================================
# ~/.config/zsh/.zshrc —— 入口文件：只做装配，内容都在 conf.d/ 与 functions/
#
#   conf.d/00-env.zsh       环境变量、PATH
#   conf.d/10-history.zsh   历史记录
#   conf.d/20-options.zsh   shell 选项、按键
#   conf.d/30-plugins.zsh   oh-my-zsh / powerlevel10k / zinit
#   conf.d/40-functions.zsh 载入 functions/*.zsh
#   conf.d/90-prompt.zsh    p10k 提示符配置（必须最后）
# ============================================================================

# 0) instant prompt 必须在任何耗时操作之前
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

typeset -g ZSH_CONFIG_DIR="${ZDOTDIR:-$HOME/.config/zsh}"

# 1) 按文件名顺序加载 conf.d（目录为空也不会报错）
for _conf in "$ZSH_CONFIG_DIR"/conf.d/*.zsh(N); do
  source "$_conf"
done
unset _conf
