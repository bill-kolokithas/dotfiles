typeset -U path
path=(
	~/bin
  ~/.local/bin
	$path
  ~/.rbenv/bin
  ~/.pyenv/bin
  ~/.asdf/shims
)

export XDG_CONFIG_HOME=~/.config
export DISABLE_SPRING=1
export EDITOR=nvim
export VISUAL=nvim
export COLORTERM=truecolor
export RIPGREP_CONFIG_PATH=~/.ripgreprc
export WORDCHARS=$WORDCHARS:
export DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$UID/bus
export MEMCACHED_URI='127.0.0.1:11211'
export AWS_PROFILE=prod_yogurt_developer
export NODE_EXTRA_CA_CERTS=/etc/ssl/certs/ca-certificates.crt
export BUFO_AWS=1
export YOGURT_RSPEC_PARALLEL_RUNS=2
export YOGURT_RSPEC_KEEP_STACKS=2
export DEVSPACE_ENABLED=false
export ENABLE_TOOL_SEARCH=true
export AWS_BUFO=1
