import psycopg2

from psycopg2 import OperationalError
from sqlalchemy import create_engine
from typing import Optional, Tuple

class Connection:
    def __init__(self, user : str, host : str, password : str, dbname : str) -> None:
        self.conn = None
        self.cursor = None
        self.engine = None
        
        self.user = user
        self.host = host
        self.password = password
        self.dbname = dbname

    def connect(self) -> None:
        """Connection to data base"""
        try:
            self.conn = psycopg2.connect(
                user = self.user,
                host = self.host,
                password = self.password,
                dbname = self.dbname
            )
            self.cursor = self.conn.cursor()
            print("Connection is available")
        except OperationalError as e:
            print(f"Connection error: {e}")

    def close(self) -> None:
        """Connection closing"""
        if self.cursor:
            self.cursor.close()
        if self.conn:
            self.conn.close()
        print("Connection is closed")

    def update_cursor(self) -> None:
        """Cursor updating"""
        self.cursor = self.conn.cursor()

    def make_engine(self) -> None:
        """sqlalchemy obj for correct working with pandas"""
        self.engine = create_engine(
            f"postgresql+psycopg2://{self.user}:{self.password}@"
            f"{self.host}/{self.dbname}"
        )
