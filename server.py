import subprocess
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import urlparse, parse_qs


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        url = urlparse(self.path)
        if url.path == "/":
            with open("index.html", "rb") as f:
                self.reply(f.read(), "text/html")
        elif url.path == "/calculate":
            query = parse_qs(url.query)
            command = ["docker", "run", "--rm", "interest:1.0"]
            for name in ["money", "years", "rate", "inflation"]:
                command.append(query.get(name, [""])[0])
            result = subprocess.run(command, capture_output=True, text=True)
            self.reply((result.stdout or result.stderr).encode(), "text/plain")
        else:
            self.send_error(404)

    def reply(self, body, content_type):
        self.send_response(200)
        self.send_header("Content-Type", content_type + "; charset=utf-8")
        self.end_headers()
        self.wfile.write(body)


print("Open http://localhost:8000")
HTTPServer(("127.0.0.1", 8000), Handler).serve_forever()
