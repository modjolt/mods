# Guard: supervisor's own tests of options, processes, supervisord and events pass
# (minus the few that write to a hard-coded /tmp path, which the sandbox closes).
out=$("$PWD/.apex/venv/bin/python" -m pytest -q -p no:cacheprovider \
  supervisor/tests/test_options.py supervisor/tests/test_process.py supervisor/tests/test_supervisord.py supervisor/tests/test_events.py \
  -k "not EntryPointTests" \
  --deselect supervisor/tests/test_options.py::ServerOptionsTests::test_processes_from_section_redirect_stderr_with_filename \
  --deselect supervisor/tests/test_options.py::ServerOptionsTests::test_options \
  --deselect supervisor/tests/test_options.py::ServerOptionsTests::test_options_ignores_space_prefixed_inline_comments \
  --deselect supervisor/tests/test_options.py::ServerOptionsTests::test_options_ignores_tab_prefixed_inline_comments \
  --deselect supervisor/tests/test_options.py::ServerOptionsTests::test_options_with_environment_expansions \
  --deselect supervisor/tests/test_options.py::ServerOptionsTests::test_processes_from_section_process_num_expansion \
  2>&1); rc=$?
echo "$out" | grep -E "^FAILED" | head -20
echo "$out" | tail -2; exit $rc
