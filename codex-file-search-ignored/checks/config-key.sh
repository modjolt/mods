# New: [tui] file_search_respect_gitignore = false is read from config.toml.
. "$MODJOLT_CHECKS/lib.sh"
one_test codex-config config_toml::tui_config_tests::modjolt_config_toml_deserializes_file_search_respect_gitignore
