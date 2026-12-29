# Sample .bashrc for SUSE Linux
# Copyright (c) SUSE Software Solutions Germany GmbH

# There are 3 different types of shells in bash: the login shell, normal shell
# and interactive shell. Login shells read ~/.profile and interactive shells
# read ~/.bashrc; in our setup, /etc/profile sources ~/.bashrc - thus all
# settings made here will also take effect in a login shell.
#
# NOTE: It is recommended to make language settings in ~/.profile rather than
# here, since multilingual X sessions would not work properly if LANG is over-
# ridden in every subshell.

test -s ~/.alias && . ~/.alias || true

branch_color='\[\033[0;32m\]' #remove \[ and \] if changed
branch_reset='\]' #removede \[ \] in order to work

uname_color='\[\033[0;93m\]'
dir_color='\[\033[0;34m\]'
reset_color='\[\033[0;00m\]'

prompt_string="${uname_color}\u ${dir_color}\w${reset_color}"

PROMPT_COMMAND="__git_ps1  \"${prompt_string}\"  \" > \" \ \"(${branch_color}%s${reset_color})\""
