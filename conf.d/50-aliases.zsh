# ============================================================================
# 50-aliases.zsh —— 用 exa 替代 ls（exa 0.10.1，Ubuntu 包构建里 git 特性被禁用，
# 所以不要加 --git，会报 "git feature was disabled in this build of exa"）
# 想用 Nerd Font 图标：给下面每条加上 --icons（需要终端字体支持）
# 想临时绕过别名：\ls
# ============================================================================

if (( $+commands[exa] )); then
  alias ls='exa --group-directories-first --color=auto'
  alias l='exa -lah --group-directories-first --color=auto'
  alias ll='exa -lh --group-directories-first --color=auto'
  alias la='exa -lahA --group-directories-first --color=auto'
  alias lt='exa --tree --level=2 --group-directories-first --color=auto'
  alias ltt='exa --tree --level=3 --group-directories-first --color=auto'
  alias lsize='exa -lah --sort=size --reverse'
  alias lnew='exa -lah --sort=newest'
fi

# ---- 配置编辑 / 重载 --------------------------------------------------------
alias zshrc='zed ~/.config/zsh/.zshrc'        # 用 zed 打开主配置
alias zrel='zed ~/.config/zsh'                # 直接打开整个配置目录
alias reload='source ~/.config/zsh/.zshrc'    # 就地重新加载（等价于重读 conf.d）
