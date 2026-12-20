# New: [tui] disable_question_auto_resolve = true is read from config.toml.
. "$MODJOLT_CHECKS/lib.sh"
one_test codex-config config_toml::tui_config_tests::modjolt_config_toml_deserializes_disable_question_auto_resolve
