#!/bin/zsh

# PATH は .zshenv から読み込む。対話シェル以外から起動されたプロセスにも
# 同じ PATH を渡すため。重複は typeset -U で除く。
typeset -U path PATH

# ------------------
# homebrew
# ------------------
path=(/opt/homebrew/bin /opt/homebrew/sbin $path)

# ------------------
# GNU coreutils
# ------------------
path=(
	/opt/homebrew/opt/coreutils/libexec/gnubin
	/opt/homebrew/opt/coreutils/gzip/gnubin
	/opt/homebrew/opt/coreutils/findutils/gnubin
	$path
)

# ------------------
# ruby / php
# ------------------
path=($HOME/.rbenv/bin $HOME/.rbenv/shims $path)
path=($HOME/pear/bin $HOME/.composer/vendor/bin $path)

# ------------------
# local file
# ------------------
# bin
path=($DOTFILES/bin $DOTFILES/bin/scripts $path)
path=($HOME/.local/bin $path)

for dir in $HOME/.local/scripts $HOME/.local/scripts/*(N/); do
	path=($dir $path)
done

# mise（対話シェルでは rc.zsh の mise activate が優先される）
path=($HOME/.local/share/mise/shims $path)

# docker
path=($HOME/.docker/bin $path)

# ------------------
# cmux
# ------------------
# サーフェス固有のシム（claude / tmux など）を先頭に置く
path=(${(M)path:#$HOME/.cmuxterm/cmux-cli-shims/*} $path)

export PATH
