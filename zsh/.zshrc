#!/bin/zsh

# Only print messages in interactive shells 
if [[ $- == *i* ]]; then  
	echo "I'm ~/rmsrc/zsh/.zshrc"
fi 


# Sourced in interactive shells only.
# It should contain commands to set up aliases, functions, options, key bindings,
# etc.
# According to this, if you rely solely on .zshrc, your non-interactive shell
# scripts won’t work if they depend on environment variables, such as $PATH.

#####
# command line aliases
#####
alias ll='ls -alF'
alias path='echo ${PATH//:/$"\n"}'
alias srcrc='source ~/.zshrc'
alias srcenv='source ~/.zshenv'
alias srcall='source ~/.zshenv  && source ~/.zshrc'
alias goenv='env | grep -E "GOPATH|GOBIN"'
alias gotest='go clean -testcache; go test ./...'
alias toersroot='ssh root@178.105.46.193'
alias toers='ssh deploy@178.105.46.193'
alias toccroot='ssh root@5.78.208.230'
alias toccOld='ssh deploy@5.78.208.230'
alias tocc="ssh -i /Users/rodrigosilveira/.ssh/callitcureit-github-actions/callitcureit_github_actions_deploy 'deploy@5.78.208.230'"
alias toersrms='ssh ers-rodrigo'
alias toersdeploy='ssh -o "ServerAliveInterval 60" -o "ServerAliveCountMax 3" ers-deploy'
alias toers-bk='ssh -i ~/.ssh/ers-deploy -o IdentitiesOnly=yes deploy@104.204.69.107'
alias flshdns='sudo killall -HUP mDNSResponder && sudo killall mDNSResponderHelper && sudo dscacheutil -flushcache'

# Navigating aliases
# alias togia='cd ~/projects/graphql-in-action'
# alias tonodes='cd ~/projects/node-scripts'
# alias totsm='cd ~/projects/rms-ts-monads'
# alias tosm='cd ~/projects/space-monad'
# alias toswiss='cd ~/projects/go-swiss-pairing'
alias tormsrc='cd ~/rmsrc'
alias togotut='cd ~/projects/go-tutorial/src'
alias togoeval='cd ~/projects/go-frameworks-eval/src'
alias togradeit='cd ~/projects/gradeit/src/github.com/RodrigoMattosoSilveira/gradeit'
alias tojwt='cd ~/projects/go-gin-jwt-ar/src'
alias togoplay='cd ~/projects/go-playground/src'
alias tocfg='cd ~/projects/config/src'
alias toersr='cd ~/projects/EnterpriseRemoteSystems'
alias toersb='cd ~/projects/EnterpriseRemoteSystems/backend'
alias toersf='cd ~/projects/EnterpriseRemoteSystems/frontend'

# make aliases
alias mrs='make run_server'
alias mrc='make run_client'
alias mru='make run_ui'

alias mcc='make clean_certificates'
alias mcg='make clean_grpc'
alias mcl='make clean'

# git alias
alias gba='git branch -a'

#####
# terminal prompt
#####
NEWLINE=$'\n'
PROMPT="%F{cyan}%n%F{white}@%F{green}%m%F{white}[%F{yellow}%d%F{white}]${NEWLINE}$ "
