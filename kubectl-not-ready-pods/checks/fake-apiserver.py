# A tiny stand-in for the Kubernetes API: discovery for v1 pods, and five pods in "default".
import json, sys
from http.server import BaseHTTPRequestHandler, HTTPServer

def pod(name, phase, ready=None):
    p = {"apiVersion": "v1", "kind": "Pod",
         "metadata": {"name": name, "namespace": "default", "uid": name, "creationTimestamp": "2026-12-21T00:00:00Z"},
         "status": {"phase": phase}}
    if ready is not None:
        p["status"]["conditions"] = [{"type": "Ready", "status": "True" if ready else "False"}]
    return p

PODS = [pod("web-ready", "Running", True), pod("web-starting", "Running", False),
        pod("web-pending", "Pending"), pod("job-done", "Succeeded", False), pod("job-failed", "Failed", False)]

ROUTES = {
    "/api": {"kind": "APIVersions", "versions": ["v1"],
             "serverAddressByClientCIDRs": [{"clientCIDR": "0.0.0.0/0", "serverAddress": "127.0.0.1"}]},
    "/apis": {"kind": "APIGroupList", "apiVersion": "v1", "groups": []},
    "/api/v1": {"kind": "APIResourceList", "groupVersion": "v1", "resources": [
        {"name": "pods", "singularName": "pod", "namespaced": True, "kind": "Pod",
         "verbs": ["get", "list"], "shortNames": ["po"]}]},
}

class H(BaseHTTPRequestHandler):
    def log_message(self, *a): pass
    def send(self, body, code=200):
        data = json.dumps(body).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)
    def do_GET(self):
        path, _, query = self.path.partition("?")
        if path in ROUTES:
            return self.send(ROUTES[path])
        if path == "/api/v1/namespaces/default/pods":
            if "as=Table" in self.headers.get("Accept", ""):
                with_obj = "includeObject=Object" in query
                rows = [{"cells": [p["metadata"]["name"], p["status"]["phase"]],
                         "object": p if with_obj else {"kind": "PartialObjectMetadata", "apiVersion": "meta.k8s.io/v1",
                                                         "metadata": p["metadata"]}} for p in PODS]
                return self.send({"kind": "Table", "apiVersion": "meta.k8s.io/v1", "metadata": {},
                                  "columnDefinitions": [{"name": "Name", "type": "string", "format": "name"},
                                                        {"name": "Status", "type": "string"}],
                                  "rows": rows})
            return self.send({"kind": "PodList", "apiVersion": "v1", "metadata": {}, "items": PODS})
        self.send({"kind": "Status", "apiVersion": "v1", "status": "Failure", "code": 404}, 404)

srv = HTTPServer(("127.0.0.1", 0), H)
print(srv.server_address[1], flush=True)
srv.serve_forever()
