# Guard: without the setting, supervisord starts all three programs at once, as it ships.
set -u
read t1 t2 t3 <<< "$(sh "$MODJOLT_CHECKS/run.sh" '')"
echo "started at: first $t1, second $t2, third $t3"
"$PWD/.apex/venv/bin/python" -c "
t1,t2,t3=$t1,$t2,$t3
assert t1 and t2 and t3, 'a program did not start'
assert max(t1,t2,t3)-min(t1,t2,t3) < 1.5, 'programs did not start together'
print('ok: all three started within %.2fs' % (max(t1,t2,t3)-min(t1,t2,t3)))
"
