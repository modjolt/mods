# Guard: kubectl's own tests of the get command still pass.
export GOCACHE="$PWD/.apex/cache/go-build" GOWORK="$PWD/go.work" GOFLAGS=-modcacherw GOTOOLCHAIN=local GOPROXY=off
out=$(go test k8s.io/kubectl/pkg/cmd/get/ 2>&1); rc=$?; echo "$out" | tail -5; exit $rc
