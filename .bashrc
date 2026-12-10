#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias git_graph='git log --all --graph --decorate'

PS1='[\u@\h \W]\$ '

source /usr/share/nvm/init-nvm.sh

if [ -f "$HOME/.secret-token" ]; then
  source "$HOME/.secret-token"
fi

if [ -f "$HOME/.aws-token" ]; then
  source "$HOME/.aws-token"
fi

export GO_INSTALL="/usr/bin/go"
export GOPATH="$HOME/.go"
export BUN_INSTALL="$HOME/.bun"
export FLAME_INSTALL="$HOME/.flamegraph"
export ZIP_DIR="$HOME/Playground/SnapShot"
export AUTOMATION="$HOME/Playground/Prompt-Automation"
export SNAPSHOT="$HOME/Playground/SnapShot-v2"
export MKCERT="$HOME/.mkcert"
export ASDF="$HOME/.asdf/shims"
export AWS_RIE="$HOME/.aws-lambda-rie"
export NVIM_HOME="$HOME/.config/nvim"
export MAVS_HOME="$WINDOWS/Desktop/Project/Mavs/mavs-product"
export MAVS="$MAVS_HOME/scripts/dev/logs"
export LOCAL_BIN="$HOME/.local"
export WORK="$HOME/Work/mavs-product"
export REMIND_DIR="$HOME/.config/remind"

export PATH="$GO_INSTALL/bin:$PATH"
export PATH="$GOPATH/bin:$PATH"
export PATH="$ZIP_DIR/bin:$PATH"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="$FLAME_INSTALL:$PATH"
export PATH="$MKCERT:$PATH"
export PATH="$AUTOMATION/dist:$PATH"
export PATH="$SNAPSHOT/bin:$PATH"
export PATH="$ASDF:$PATH"
export PATH="$AWS_RIE:$PATH"
export PATH="$NVIM_HOME/scripts:$PATH"
export PATH="$LOCAL_BIN/bin:$PATH"

DEV_SCRIPT="$WORK/scripts/dev/dev.py"

alias infra-start="python $DEV_SCRIPT infra start"
alias infra-pause="python $DEV_SCRIPT infra pause"
alias infra-stop="python $DEV_SCRIPT infra stop"

alias service-start="python $DEV_SCRIPT service start --service "
alias service-restart="python $DEV_SCRIPT service restart --service "
alias service-stop="python $DEV_SCRIPT service stop"

mkcdir() {
  mkdir -p "$1" && cd "$1"
}

remind_me() {
  remind -n "$REMIND_DIR"
}

remind_me
