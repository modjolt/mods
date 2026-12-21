# New: the same from lerna.json, "command.publish.verifyWorkingTree": false.
. "$MODJOLT_CHECKS/lib.sh" config
python3 -c "import json;d=json.load(open('lerna.json'));d['command']={'publish':{'verifyWorkingTree':False}};json.dump(d,open('lerna.json','w'))"
git -c user.name=t -c user.email=t@t commit -qm config lerna.json && git status --short
lerna publish from-package --yes --registry "$REG"; code=$?
p=$(published); echo "exit $code; published: [$p]"
[ "$code" -eq 0 ] && [ "$p" = "@mjcheck/a @mjcheck/b " ] || { echo "FAIL: lerna.json setting did not allow the publish"; exit 1; }
echo "ok: lerna.json verifyWorkingTree false works"
