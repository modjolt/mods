# Guard: without the setting, a non-blocking question still auto-resolves after the grace period and countdown, as Codex ships it.
. "$MODJOLT_CHECKS/lib.sh"
one_test codex-tui bottom_pane::request_user_input::tests::nonblocking_question_auto_resolves_over_picker_after_typing_delay && one_test codex-tui bottom_pane::request_user_input::tests::auto_resolution_hides_timer_during_grace_period
