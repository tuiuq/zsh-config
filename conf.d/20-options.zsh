# ============================================================================
# 20-options.zsh —— shell 选项与按键
# ============================================================================

setopt autocd                # 直接输入目录名即 cd
setopt interactive_comments  # 交互式下允许 # 注释
setopt prompt_subst          # 提示符变量展开
setopt no_beep

KEYTIMEOUT=1                 # Esc 反应更快（默认 40 太钝）
ulimit -s 8192               # 与原配置一致，部分 native 模块需要较大栈
