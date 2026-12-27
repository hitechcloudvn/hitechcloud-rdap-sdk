"""Example: credentials come from HITECHCLOUD_RDAP_KEY."""

from hitechcloud_rdap import ApiError, Rdap


def main() -> None:
    client = Rdap()
    try:
        print(client.system.health())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
