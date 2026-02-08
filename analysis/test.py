import pytest

from connection import Connection

USER = ""
HOST = ""
PASSWORD = ""
DBNAME = ""

@pytest.fixture(scope="module")
def get_connection():
    """Fixture for pytest testing"""
    conn = Connection(USER, HOST, PASSWORD, DBNAME)
    conn.connect()
    yield conn
    conn.close()

class Test:
    def test_stations_count(self, get_connection) -> None:
        """Check stations number"""
        get_connection.update_cursor()
        with get_connection.cursor as cur:
            cur.execute("""
                SELECT COUNT(*) FROM rsystem.stations;
            """)
            count = cur.fetchone()[0]
            assert count == 19

    def test_seat_availability(self, get_connection) -> None:
        """Check function <is_available>"""
        get_connection.update_cursor()
        with get_connection.cursor as cur:
            cur.execute("""
                SELECT route_id, seat_number FROM rsystem.tickets LIMIT 1;
            """)
            route_id, seat = cur.fetchone()
        
            cur.execute(f"""
                SELECT rsystem.is_available({route_id}, '{seat}');
            """)
            assert cur.fetchone()[0] is False

    def test_ticket_price_stats(self, get_connection) -> None:
        """Check price statistick"""
        get_connection.update_cursor()
        with get_connection.cursor as cur:
            cur.execute("""
                SELECT AVG(price), MIN(price), MAX(price) 
                FROM rsystem.tickets;
            """)
            stats = cur.fetchone()
            assert stats[0] > 0
            assert stats[1] <= stats[2]

    def test_scd(self, get_connection):
        """Check scd4 for routes"""
        get_connection.update_cursor()
        with get_connection.cursor as cur:
            cur.execute("""
                SELECT COUNT(*) FROM rsystem.routes_history;
            """)
            stat1 = cur.fetchone()
        get_connection.update_cursor()
        with get_connection.cursor as cur:
            cur.execute("""
                UPDATE rsystem.routes 
                SET arrival_time = '2028-03-25 19:53:10'
                WHERE id = 1;
            """)
        get_connection.update_cursor()
        with get_connection.cursor as cur:
            cur.execute("""
                SELECT COUNT(*) FROM rsystem.routes_history;
            """)
            stat2 = cur.fetchone()
        assert stat2[0] - stat1[0] == 1

    def test_route_validation(self, get_connection):
        """Trying to insert incorrect time interval (checking trigger)"""
        get_connection.update_cursor()
        with get_connection.cursor as cur:
            with pytest.raises(Exception):
                cur.execute("""
                    INSERT INTO rsystem.routes 
                    (start_id, destination_id, departure_time, arrival_time, train_id)
                    VALUES (1, 2, '2023-01-01 12:00', '2023-01-01 11:00', 1);
                """)
                get_connection.commit()
