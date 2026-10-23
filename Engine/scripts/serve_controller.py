"""Serve the unified local Ti60 controller using the Python standard library."""
import argparse
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import webbrowser

ROOT = Path(__file__).resolve().parents[1]


class ControllerHandler(SimpleHTTPRequestHandler):
    extensions_map = {**SimpleHTTPRequestHandler.extensions_map, '.mjs': 'text/javascript'}

    def end_headers(self):
        self.send_header('Cache-Control', 'no-store')
        self.send_header('Permissions-Policy', 'serial=(self), gamepad=(self)')
        super().end_headers()


def main():
    parser = argparse.ArgumentParser(description='Ti60 Demo与游戏统一控制台')
    parser.add_argument('--port', type=int, default=18765)
    parser.add_argument('--open', action='store_true', help='打开默认浏览器')
    args = parser.parse_args()
    handler = partial(ControllerHandler, directory=str(ROOT / 'web/controller'))
    try:
        server = ThreadingHTTPServer(('127.0.0.1', args.port), handler)
    except OSError as error:
        raise SystemExit(f'本机端口 {args.port} 无法启动：{error}') from error
    url = f'http://127.0.0.1:{args.port}/'
    print(f'Ti60 统一控制台：{url}\n使用 Chrome 或 Edge；按 Ctrl+C 关闭本机服务。', flush=True)
    with server:
        if args.open:
            webbrowser.open(url)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass


if __name__ == '__main__':
    main()
