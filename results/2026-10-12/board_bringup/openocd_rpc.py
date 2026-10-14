"""Send an explicit Tcl command to the user's existing local OpenOCD server."""
import socket
import sys

command = sys.argv[1]
with socket.create_connection(('127.0.0.1', 6666), timeout=10) as connection:
    connection.settimeout(900)
    connection.sendall(('capture {' + command + '}\x1a').encode())
    received = bytearray()
    while b'\x1a' not in received:
        chunk = connection.recv(65536)
        if not chunk:
            raise RuntimeError('OpenOCD closed the connection before returning a result')
        received.extend(chunk)
    print(received.split(b'\x1a', 1)[0].decode(errors='replace'))
