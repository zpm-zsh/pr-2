#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-2

run_hooks
assert_eq '>' "$(plain "$pr_2")" 'default symbol is >'

PR_2_SYMBOL='»'
run_hooks
assert_match '»' "$(plain "$pr_2")" 'PR_2_SYMBOL set after load is used'

PR_2_SYMBOL='%'
run_hooks
assert_match '%' "$(plain "$pr_2")" 'a literal % in the symbol is shown'
assert_eq 0 "$(plain "$pr_2" | grep -c '%{')" 'a literal % does not open a prompt escape'

harness_finish
