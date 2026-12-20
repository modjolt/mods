# New: with disable_question_auto_resolve, a non-blocking question is still waiting an hour later, shows no countdown, and nothing was answered for you.
. "$MODJOLT_CHECKS/lib.sh"
one_test codex-tui bottom_pane::request_user_input::tests::modjolt_disabled_auto_resolve_waits_for_answer && one_test codex-tui bottom_pane::request_user_input::tests::modjolt_disabled_auto_resolve_shows_no_countdown
