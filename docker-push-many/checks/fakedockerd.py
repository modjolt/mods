# A stand-in Docker daemon on a unix socket: answers /_ping and image push, logs every pushed image.
# Usage: python3 fakedockerd.py <port-file> <log> [failing-name ...]  (listens on 127.0.0.1, a free port)
import http.server, json, os, socket, socketserver, sys, urllib.parse
sock, log, failing = sys.argv[1], sys.argv[2], set(sys.argv[3:])
class H(http.server.BaseHTTPRequestHandler):
    protocol_version = 'HTTP/1.1'
    def log_message(self, *a): pass
    def address_string(self): return 'unix'
    def reply(self, code, body=b'', ctype='application/json'):
        self.send_response(code); self.send_header('Api-Version', '1.52'); self.send_header('Content-Type', ctype)
        self.send_header('Content-Length', str(len(body))); self.end_headers(); self.wfile.write(body)
    def do_HEAD(self): self.reply(200)
    def do_GET(self):
        if self.path.endswith('/_ping'): return self.reply(200, b'OK', 'text/plain')
        if self.path.endswith('/version'): return self.reply(200, json.dumps({'ApiVersion': '1.52', 'Version': '29.0.0', 'Os': 'linux', 'Arch': 'arm64'}).encode())
        self.reply(404, b'{"message":"not here"}')
    def do_POST(self):
        u = urllib.parse.urlparse(self.path); q = urllib.parse.parse_qs(u.query)
        n = int(self.headers.get('Content-Length') or 0); self.rfile.read(n)
        parts = u.path.split('/images/', 1)
        if len(parts) == 2 and parts[1].endswith('/push'):
            name = urllib.parse.unquote(parts[1][:-5]); tag = q.get('tag', [''])[0]
            ref = name + (':' + tag if tag else '')
            with open(log, 'a') as f: f.write(ref + '\n')
            if ref in failing:
                body = json.dumps({'errorDetail': {'message': 'denied: ' + ref}, 'error': 'denied: ' + ref}) + '\n'
            else:
                body = json.dumps({'status': 'The push refers to repository [' + name + ']'}) + '\n' + json.dumps({'status': (tag or 'latest') + ': digest: sha256:' + '0' * 64 + ' size: 1'}) + '\n'
            return self.reply(200, body.encode())
        self.reply(404, b'{"message":"not here"}')
class S(socketserver.ThreadingMixIn, http.server.HTTPServer):
    daemon_threads = True
srv = S(('127.0.0.1', 0), H)
tmp = sock + '.tmp'; open(tmp, 'w').write(str(srv.server_address[1])); os.replace(tmp, sock)
srv.serve_forever()
