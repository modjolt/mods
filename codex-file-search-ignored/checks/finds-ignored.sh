# New: with file_search_respect_gitignore = false, @ search finds a file inside a git-ignored folder, the .git folder stays out, and the default still hides the ignored file.
. "$MODJOLT_CHECKS/lib.sh"
one_test codex-tui file_search::modjolt_tests::finds_gitignored_files_when_disabled && one_test codex-tui file_search::modjolt_tests::git_folder_stays_out_when_disabled && one_test codex-tui file_search::modjolt_tests::default_hides_gitignored_files
