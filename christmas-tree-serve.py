#!/usr/bin/env python3
"""Local static server with MIME types needed for MediaPipe (mjs/wasm)."""
from __future__ import print_function

import os
import sys

try:
    import http.server as http_server
    import socketserver
    import mimetypes
except ImportError:
    print("Python 3 is required.")
    sys.exit(1)

mimetypes.add_type("text/javascript", ".js")
mimetypes.add_type("text/javascript", ".mjs")
mimetypes.add_type("application/wasm", ".wasm")
mimetypes.add_type("application/octet-stream", ".task")

PORT = 8765
BIND = "127.0.0.1"
if len(sys.argv) >= 2:
    PORT = int(sys.argv[1])
if len(sys.argv) >= 3:
    BIND = sys.argv[2]

class Handler(http_server.SimpleHTTPRequestHandler):
    extensions_map = dict(getattr(http_server.SimpleHTTPRequestHandler, "extensions_map", {}))
    extensions_map.update({
        ".html": "text/html; charset=utf-8",
        ".js": "text/javascript",
        ".mjs": "text/javascript",
        ".css": "text/css",
        ".wasm": "application/wasm",
        ".task": "application/octet-stream",
        ".json": "application/json",
        ".png": "image/png",
        ".jpg": "image/jpeg",
        ".jpeg": "image/jpeg",
        ".webp": "image/webp",
        ".svg": "image/svg+xml",
    })

    def log_message(self, fmt, *args):
        sys.stderr.write("[%s] %s\n" % (self.log_date_time_string(), fmt % args))

    def end_headers(self):
        self.send_header("Cache-Control", "public, max-age=3600")
        http_server.SimpleHTTPRequestHandler.end_headers(self)

class ThreadedServer(socketserver.ThreadingMixIn, http_server.HTTPServer):
    daemon_threads = True
    allow_reuse_address = True

def main():
    server = ThreadedServer((BIND, PORT), Handler)
    print("Serving %s at http://%s:%s/" % (os.getcwd(), BIND, PORT))
    print("Close this window to stop.")
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\nStopped.")
        server.server_close()

if __name__ == "__main__":
    main()
