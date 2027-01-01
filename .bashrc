test -s /etc/bashrc && . /etc/bashrc || true
test -s ${HOME}/.alias    && . ${HOME}/.alias || true

uname_color='\[\033[0;93m\]'
dir_color='\[\033[0;34m\]'
reset_color='\[\033[0;00m\]'

prompt_string="${uname_color}\u ${dir_color}\w${reset_color}"

if declare -F  __git_ps1 > /dev/null 2>&1
then
    branch_color='\[\033[0;32m\]' #remove \[ and \] if changed

    PROMPT_COMMAND="__git_ps1  \"${prompt_string}\"  \" > \" \ \"(${branch_color}%s${reset_color})\""
else
    PROMPT_COMMAND="${prompt_string}"
fi
