from http.server import BaseHTTPRequestHandler, HTTPServer
import json
class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        status=200 if self.path in ('/','/health') else 404
        self.send_response(status)
        self.send_header('Content-Type','application/json')
        self.end_headers()
        self.wfile.write(json.dumps({'status':'ok' if status==200 else 'not found'}).encode())
if __name__=='__main__':
    HTTPServer(('0.0.0.0',8080),Handler).serve_forever()
