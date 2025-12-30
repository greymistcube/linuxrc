#!/usr/bin/bash

# setting up .vimrc
VIMRC="$HOME/.vimrc"
if [[ -e "$VIMRC" ]]
then
    echo "$VIMRC already exists"
else
    echo "syntax on" >> "$VIMRC"
    echo "set tabstop=4" >> "$VIMRC"
    echo "set shiftwidth=4" >> "$VIMRC"
    echo "set expandtab" >> "$VIMRC"
    echo "set listchars=tab:>·,trail:·,extends:>,precedes:<,eol:$" >> "$VIMRC"
    echo "set hlsearch" >> "$VIMRC"
    echo "successfully setup $VIMRC"
fi

# setting up .bash-git-prompt
BASHGITPROMPT="$HOME/.bash-git-prompt"
THEMENAME="Link_Ubuntu.bgptheme"
THEMEURL="https://raw.githubusercontent.com/greymistcube/linuxrc/refs/heads/master/$THEMENAME"
THEMEPATH="$BASHGITPROMPT/themes/$THEMENAME"
if [[ -e "$BASHGITPROMPT" ]]
then
    echo "$BASHGITPROMPT already exists"
else
    git clone \
        https://github.com/magicmonty/bash-git-prompt \
        "$BASHGITPROMPT" --depth=1
    wget "$THEMEURL" -O "$THEMEPATH"
fi

BASHRC="$HOME/.bashrc"
if [[ ! -e "$BASHRC" ]]
then
    echo "$BASHRC does not exist"
else
    echo "" >> "$BASHRC"
    echo "# bash git prompt" >> "$BASHRC"
    echo "if [ -f ~/.bash-git-prompt/gitprompt.sh ]; then" >> "$BASHRC"
    echo "    GIT_PROMPT_ONLY_IN_REPO=0" >> "$BASHRC"
    echo "    GIT_PROMPT_THEME=Link_Ubuntu" >> "$BASHRC"
    echo "    source ~/.bash-git-prompt/gitprompt.sh" >> "$BASHRC"
    echo "fi" >> "$BASHRC"
fi

# setting up trimmed directory path
if [[ ! -e "$BASHRC" ]]
then
    echo "$BASHRC does not exist"
else
    echo "" >> "$BASHRC"
    echo "# Trim directory path" >> "$BASHRC"
    echo "PROMPT_DIRTRIM=1" >> "$BASHRC"
fi

# setting up colored less
LESS="$HOME/.LESS_TERMCAP"
if [[ -e "$LESS" ]]
then
    echo "$LESS already exists"
else
    echo "export LESS_TERMCAP_mb=\$(tput bold; tput setaf 6)" >> "$LESS"
    echo "export LESS_TERMCAP_md=\$(tput bold; tput setaf 2)" >> "$LESS"
    echo "export LESS_TERMCAP_me=\$(tput sgr0)" >> "$LESS"
    echo "export LESS_TERMCAP_so=\$(tput bold; tput setaf 0; tput setab 7)" >> "$LESS"
    echo "export LESS_TERMCAP_se=\$(tput rmso; tput sgr0)" >> "$LESS"
    echo "export LESS_TERMCAP_us=\$(tput smul; tput bold; tput setaf 3)" >> "$LESS"
    echo "export LESS_TERMCAP_ue=\$(tput rmul; tput sgr0)" >> "$LESS"
    echo "export LESS_TERMCAP_mr=\$(tput rev)" >> "$LESS"
    echo "export LESS_TERMCAP_mh=\$(tput dim)" >> "$LESS"
    echo "export LESS_TERMCAP_ZN=\$(tput ssubm)" >> "$LESS"
    echo "export LESS_TERMCAP_ZV=\$(tput rsubm)" >> "$LESS"
    echo "export LESS_TERMCAP_ZO=\$(tput ssupm)" >> "$LESS"
    echo "export LESS_TERMCAP_ZW=\$(tput rsupm)" >> "$LESS"
    echo "export GROFF_NO_SGR=1" >> "$LESS"
fi

if [[ ! -e "$BASHRC" ]]
then
    echo "$BASHRC does not exist"
else
    echo "" >> "$BASHRC"
    echo "# Get color support for 'less'" >> "$BASHRC"
    echo "export LESS=\"--RAW-CONTROL-CHARS\"" >> "$BASHRC"
    echo "" >> "$BASHRC"
    echo "# Use colors for less, man, etc." >> "$BASHRC"
    echo "if [ -f ~/.LESS_TERMCAP ]; then" >> "$BASHRC"
    echo "    source ~/.LESS_TERMCAP" >> "$BASHRC"
    echo "fi" >> "$BASHRC"
fi
