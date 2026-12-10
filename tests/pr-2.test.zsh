#!/usr/bin/env zsh
source "${PROMPT_BUILDER:-$HOME/Projects/GitHub/zpm-zsh/prompt-builder}/ci/harness.zsh"

load_plugin colors
load_plugin pr-2

run_hooks
assert_eq '>' "$(plain "$pr_2")" 'default symbol is >'

PR_2_SYMBOL='»'
run_hooks
assert_match '»' "$(plain "$pr_2")" 'PR_2_SYMBOL set after load is used'

harness_finish
