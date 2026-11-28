# fzf 0.29（apt 版）不支持 `fzf --zsh`，改用软件包自带的集成脚本
if [[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ]]; then
  source /usr/share/doc/fzf/examples/key-bindings.zsh   # Ctrl+T / Ctrl+R / Alt+C
fi
if [[ -f /usr/share/doc/fzf/examples/completion.zsh ]]; then
  source /usr/share/doc/fzf/examples/completion.zsh     # **<Tab> 补全触发 fzf
fi
# zoxide 0.4.3（Ubuntu 22.04 的 apt 版）的 _z_cd 里调用的是 `cd` 而非 `\builtin cd`，
# 会和它自己的 cd() 包装互相调用 -> cd: maximum nested function level reached
# 升到 zoxide >= 0.9（GitHub release 二进制或 cargo install）后可改回：
#   eval "$(zoxide init zsh --cmd cd)"
# 暂时由 rupa/z 提供 z 跳转，不让 zoxide 接管 cd：
# (( $+commands[zoxide] )) && eval "$(zoxide init zsh --cmd cd)"

# ---- 即时加载：启动时立刻可用 -------------------------------------------
zinit light zsh-users/zsh-autosuggestions        # 灰色历史建议，→ / End 接受
# zsh-syntax-highlighting 已移到 conf.d/95-syntax-highlighting.zsh（必须最后加载）
# zinit light zsh-users/zsh-completions          # 补全定义集合

# ---- turbo 延迟加载：提示符先出来，插件随后在后台装好 -------------------
zinit ice wait lucid
zinit light Aloxaf/fzf-tab                       # 补全菜单换成 fzf（需先装 fzf）

zinit ice wait lucid
zinit light zsh-users/zsh-history-substring-search

# ---- 只取仓库里的某一个文件（不用整仓） ---------------------------------
zinit ice wait lucid
zinit snippet https://github.com/rupa/z/blob/master/z.sh   # z 跳转，就是你家目录那个 .z 的升级用法
