#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

: ${PR_2_SYMBOL:='>'}

typeset -g pr_2=''

function _pr_2_prompt() {
  pr_2="%{${c[green]}${c[bold]}%}%_${PR_2_SYMBOL//\%/%%}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_2_prompt
_pr_2_prompt
