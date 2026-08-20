from http.server import BaseHTTPRequestHandler, HTTPServer
import json
import socket


class HealthHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/health":
            response = {
                "service": "production-linux-fleet",
                "hostname": socket.gethostname(),
                "status": "healthy"
            }

            body = json.dumps(response).encode()

            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)
        else:
            self.send_response(404)
            self.end_headers()

    def log_message(self, format, *args):
        print(f"{self.address_string()} - {format % args}")


server = HTTPServer(("0.0.0.0", 8081), HealthHandler)

print("Fleet demo service listening on port 8081")

server.serve_forever()
