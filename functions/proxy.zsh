# ============================================================================
# functions/proxy.zsh —— 代理开关（默认每个交互 shell 自动开启）
#
# 本机是 mihomo 规则分流（rule 模式）：哪些走代理、哪些直连由 mihomo 判断，
# 所以系统侧保持“代理常开”才是对的 —— env 里始终有 http(s)_proxy，
# 命中 DIRECT 规则的请求 mihomo 自己直连，不需要我们反复开关。
#
#   proxy      手动开启（并打印当前状态）
#   unproxy    关闭（临时裸连用）
#   本次不自动开：   ZSH_AUTO_PROXY=0 zsh
#   永久不自动开：   在 ~/.config/zsh/.zshenv 里 export ZSH_AUTO_PROXY=0
# ============================================================================

: ${ZSH_AUTO_PROXY:=1}
: ${ZSH_PROXY_HOST:=127.0.0.1}
: ${ZSH_PROXY_PORT:=7890}

_proxy_url() { print -r -- "http://${ZSH_PROXY_HOST}:${ZSH_PROXY_PORT}" }

proxy_info() {
  print -r -- "http_proxy : ${http_proxy:-<unset>}"
  print -r -- "https_proxy: ${https_proxy:-<unset>}"
  print -r -- "all_proxy  : ${all_proxy:-<unset>}"
  print -r -- "no_proxy   : ${no_proxy:-<unset>}"
  print -r -- "git proxy  : $(git config --get http.proxy 2>/dev/null || print -r -- '<unset>')"
}

# proxy_on [-q]   -q = 静默（自动开启时用，避免刷屏打断 p10k instant prompt）
proxy_on() {
  local quiet=0
  [[ ${1:-} == -q ]] && quiet=1

  local url=$(_proxy_url)
  export http_proxy=$url https_proxy=$url all_proxy=$url
  export HTTP_PROXY=$url HTTPS_PROXY=$url ALL_PROXY=$url
  export no_proxy='localhost,127.0.0.1,::1,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16,.local'
  export NO_PROXY=$no_proxy

  if (( $+commands[git] )); then
    local want="socks5://${ZSH_PROXY_HOST}:${ZSH_PROXY_PORT}"
    [[ $(git config --global --get http.proxy  2>/dev/null) == $want ]] || git config --global http.proxy  $want
    [[ $(git config --global --get https.proxy 2>/dev/null) == $want ]] || git config --global https.proxy $want
  fi

  (( quiet )) || proxy_info
}

proxy_off() {
  unset http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY no_proxy NO_PROXY
  if (( $+commands[git] )); then
    git config --global --unset http.proxy  2>/dev/null
    git config --global --unset https.proxy 2>/dev/null
  fi
  proxy_info
}

# 快速自检：走代理拉一个 204
proxy_test() {
  curl -sS -m 8 -x "$(_proxy_url)" -o /dev/null \
    -w 'proxy  -> HTTP %{http_code}  %{time_total}s\n' \
    https://www.gstatic.com/generate_204
}

alias proxy='proxy_on'
alias unproxy='proxy_off'

# 交互 shell 自动开启（静默）
if (( ZSH_AUTO_PROXY )); then
  proxy_on -q
fi

true
