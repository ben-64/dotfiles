#!/bin/sh

TOOLS="${TOOLS:-$HOME/Documents/tools}"
CHEATSHEETS="${CHEATSHEETS:-$HOME/Documents/cheatsheets}"
PYENV="${PYENV:-$HOME/local/env}"
export CARGO_TARGET_DIR="$HOME/.cargo-target"
export PATH=$PATH:~/.cargo/bin

kernel=$(uname)
if [ $kernel = "Darwin" ]; then
	export SYSTEM_TYPE="macos"
else
	export SYSTEM_TYPE="linux"
fi


### FUNCTIONS
if_exist() {
    which $1 > /dev/null 2>/dev/null
    if [ $? -eq 0 ]; then
        eval $2
    else
        [ $# -eq 3 ] && eval $3
    fi
}

exist() {
    which $1 > /dev/null 2>/dev/null
    return $?
}

