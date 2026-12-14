alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias git_graph='git log --all --graph --decorate'

alias infra-start="python $DEV_SCRIPT infra start"
alias infra-pause="python $DEV_SCRIPT infra pause"
alias infra-stop="python $DEV_SCRIPT infra stop"

alias service-start="python $DEV_SCRIPT service start --service "
alias service-restart="python $DEV_SCRIPT service restart --service "
alias service-stop="python $DEV_SCRIPT service stop"
