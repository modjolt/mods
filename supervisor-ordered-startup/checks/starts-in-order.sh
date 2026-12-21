# New: with ordered_startup = true, priority 2 starts only after priority 1 is RUNNING (startsecs 2), and priority 3 after priority 2.
set -u
read t1 t2 t3 <<< "$(sh "$MODJOLT_CHECKS/run.sh" 'ordered_startup = true')"
echo "started at: first $t1, second $t2, third $t3"
"$PWD/.apex/venv/bin/python" -c "
t1,t2,t3=$t1,$t2,$t3
assert t1 and t2 and t3, 'a program did not start'
assert t2-t1 >= 1.9, f'second started {t2-t1:.2f}s after first, before first was RUNNING'
assert t3-t2 >= 1.9, f'third started {t3-t2:.2f}s after second, before second was RUNNING'
print(f'ok: second {t2-t1:.1f}s after first, third {t3-t2:.1f}s after second')
"
