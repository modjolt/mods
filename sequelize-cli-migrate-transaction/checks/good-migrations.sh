# Guard: successful migrations and undo still work, with and without --transaction.
. "$MODJOLT_CHECKS/lib.sh" good-migrations
cp test/support/assets/migrations/20111117063700-createPerson.js test/support/assets/migrations/20170526153000-createPost.js "$P/migrations/"
cli db:migrate --transaction || exit 1
t=$(tables); echo "after migrate: [$t]"
[ "$t" = "Person Post SequelizeMeta" ] || { echo "FAIL: expected Person, Post, SequelizeMeta"; exit 1; }
cli db:migrate:undo:all --transaction || exit 1
t=$(tables); echo "after undo:all: [$t]"
[ "$t" = "SequelizeMeta" ] || { echo "FAIL: undo:all left tables"; exit 1; }
cli db:migrate || exit 1
[ "$(tables)" = "Person Post SequelizeMeta" ] || { echo "FAIL: plain migrate"; exit 1; }
echo "ok: migrate and undo:all work with and without --transaction"
