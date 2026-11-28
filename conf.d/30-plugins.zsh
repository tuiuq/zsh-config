# ============================================================================
# 30-plugins.zsh —— oh-my-zsh + powerlevel10k + zinit
# ============================================================================

export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
ZSH_THEME="powerlevel10k/powerlevel10k"

# OMZ 自动更新：每 14 天检查一次，自动应用
zstyle ':omz:update' mode auto
zstyle ':omz:update' frequency 14

source "$ZSH/oh-my-zsh.sh"

# ---------------------------------------------------------------- zinit -----
ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit"

if [[ ! -f "$ZINIT_HOME/zinit.git/zinit.zsh" ]]; then
  print -P "%F{33}%F{220}Installing zinit…%f"
  command mkdir -p "$ZINIT_HOME" && command chmod g-rwX "$ZINIT_HOME"
  command git clone https://github.com/zdharma-continuum/zinit "$ZINIT_HOME/zinit.git"
fi

source "$ZINIT_HOME/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# 几个必需的 annex（turbo 关闭时才能加载）
zinit light-mode for \
  zdharma-continuum/zinit-annex-as-monitor \
  zdharma-continuum/zinit-annex-bin-gem-node \
  zdharma-continuum/zinit-annex-patch-dl \
  zdharma-continuum/zinit-annex-rust

zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::extract
