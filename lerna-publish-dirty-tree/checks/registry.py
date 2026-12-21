# A stand-in npm registry on localhost: every package is unpublished (404), and each publish (PUT) is written to published.txt.
import http.server, sys, json
out = sys.argv[2]
class H(http.server.BaseHTTPRequestHandler):
    def log_message(self, *a): pass
    def do_GET(self):
        self.send_response(404); self.send_header('content-type','application/json'); self.end_headers(); self.wfile.write(b'{"error":"not_found"}')
    def do_PUT(self):
        body = self.rfile.read(int(self.headers.get('content-length', 0)))
        name = json.loads(body).get('name', '?')
        open(out, 'a').write(name + '\n')
        self.send_response(201); self.send_header('content-type','application/json'); self.end_headers(); self.wfile.write(b'{"ok":true}')
s = http.server.HTTPServer(('127.0.0.1', 0), H)
open(sys.argv[1], 'w').write(str(s.server_port))
s.serve_forever()
