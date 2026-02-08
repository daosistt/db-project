from connection import Connection
from analysis import analyze_data

USER = ""
HOST = ""
PASSWORD = ""
DBNAME = ""

def main() -> None:
    try:
        conn = Connection(USER, HOST, PASSWORD, DBNAME)
        conn.connect()
        conn.make_engine()
        analyze_data(conn)
    finally:
        conn.close()


if __name__ == "__main__":
    main()
