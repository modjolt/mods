# New: docker push with several images pushes each of them, in order, and exits 0.
. "$MODJOLT_CHECKS/lib.sh"; start
out=$(dk push org/image-a:some_tag org/image-b:other_tag org/image-a:latest 2>&1) || fail "exit $?: $out"
got=$(tr '\n' ' ' < "$LOG")
[ "$got" = "docker.io/org/image-a:some_tag docker.io/org/image-b:other_tag docker.io/org/image-a:latest " ] || [ "$got" = "org/image-a:some_tag org/image-b:other_tag org/image-a:latest " ] || fail "pushed: $got"
stop; echo ok
