def parse_port(value):
    port = int(value)
    if port < 0 or port > 65535:
        raise ValueError("bad port")
    return port


def join_host(host, port):
    return host + ":" + str(port)
