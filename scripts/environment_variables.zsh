export HISTFILESIZE=10000

export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH 
# export PATH="$HOME/.asdf/bin:$HOME/.asdf/shims:$PATH"

# golang disabled
# export GOROOT=~/.asdf/installs/golang/$(asdf current golang | awk '{print $2}')/go/
# export PATH=$PATH:$GOPATH/bin
# export PATH=$PATH:$GOROOT/bin
# export GOPATH=$(go env GOPATH)
# export PATH="$PATH:$(go env GOPATH)/bin"
export GOBIN="$HOME/.local/bin"
export PATH="$GOBIN:$PATH"

export CGO_ENABLED=1


export ZSH_DISABLE_COMPFIX="true"
export SOLARIZED_THEME="dark"
export FORCE_COLOR=true
export FZF_DEFAULT_COMMAND='rg --files --hidden --follow --no-messages -g "!{.git}"'

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
command -v pyenv >/dev/null && eval "$(pyenv init -)"

HOMEBREW_NO_INSTALL_UPGRADE=1

export NVIM_MAGIC_LOGLEVEL='debug'

[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"
