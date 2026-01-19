def parse_request(message):
    parts = message.strip().split("|")
    return parts[0], parts[1:]