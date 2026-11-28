# zsh 配置（XDG 布局）

Ubuntu 22.04 (WSL2) 上的 zsh 配置，`ZDOTDIR` 指向 `~/.config/zsh`，
配置按模块拆分在 `conf.d/`，自定义函数放在 `functions/`。

## 结构

```
~/.zshenv                    引导文件，只有一行：export ZDOTDIR=～/.config/zsh
~/.config/zsh/
├── .zshenv                  环境变量（XDG 目录、EDITOR、LANG）
├── .zshrc                   入口：p10k instant prompt + 遍历 conf.d
├── .p10k.zsh                powerlevel10k 配置
├── conf.d/
│   ├── 00-env.zsh           PATH、PAGER/LESS、manpath
│   ├── 10-history.zsh       历史记录（写到 ~/.local/state/zsh/history）
│   ├── 20-options.zsh       setopt、KEYTIMEOUT、ulimit
│   ├── 30-plugins.zsh       oh-my-zsh + p10k 主题 + zinit
│   ├── 35-plugins-extra.zsh autosuggestions / fzf 集成 / fzf-tab / z
│   ├── 40-functions.zsh     自动加载 functions/*.zsh
│   ├── 50-aliases.zsh       exa 别名、zshrc / reload
│   ├── 90-prompt.zsh        source .p10k.zsh（必须最后之一）
│   └── 95-syntax-highlighting.zsh  语法高亮（必须真正最后）
└── functions/
    └── proxy.zsh            proxy_on / proxy_off / proxy_info / proxy_test
```

加载链：`~/.zshenv`（设 ZDOTDIR）→ `$ZDOTDIR/.zshenv` → `$ZDOTDIR/.zshrc`
→ `conf.d/*.zsh`（按文件名排序）→ `functions/*.zsh`。

## 依赖

| 组件 | 说明 |
|---|---|
| zsh ≥ 5.8 | `apt install zsh` |
| oh-my-zsh | 装在 `~/.oh-my-zsh` |
| zinit | 首次启动自动 clone 到 `~/.local/share/zinit` |
| powerlevel10k | 作为 OMZ 主题，配置在 `.p10k.zsh` |
| exa | 可选，`ls` 系列别名的后端 |
| fzf 0.29 (apt) | 可选，用软件包自带的集成脚本（`--zsh` 需要 0.48+） |
| zoxide | 可选，`zoxide init zsh --cmd cd` |

## 安装到新机器

```bash
git clone <this-repo> ~/.config/zsh
echo 'export ZDOTDIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"' > ~/.zshenv
exec zsh    # 首次启动会自动 clone zinit
```

## 日常维护

- 改行为：在 `conf.d/` 新增 `NN-xxx.zsh`，编号决定加载顺序
- 加函数：在 `functions/` 放一个 `.zsh` 文件，自动加载
- 改完生效：`reload`（就地重读）或 `exec zsh`（彻底重启）
- 编辑配置：`zshrc`（用 zed 打开 `.zshrc`），`zrel`（打开整个目录）
- 备份文件统一在 `~/.local/state/zsh/backups/`，不进仓库

## 已知取舍

- 代理默认开启（mihomo 规则分流，直连/代理由规则决定），`unproxy` 可临时关闭
- 语法高亮用 turbo 延迟加载，排在 p10k 之后以保证钩子不被覆盖
- fzf 用 apt 版 0.29，集成走 `/usr/share/doc/fzf/examples/*`
