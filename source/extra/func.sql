-- FUNCTIONS --

/* Train occupancy, % */

CREATE OR REPLACE FUNCTION rsystem.train_occupancy(tr_id INT)
RETURNS FLOAT AS $$
DECLARE
    capacity FLOAT;
    booked_places INT;
    occupancy FLOAT;
BEGIN
    SELECT t.capacity INTO capacity
    FROM rsystem.trains AS t
    WHERE t.id = tr_id;
    
    SELECT COUNT(*) INTO booked_places
    FROM rsystem.tickets AS tk
    JOIN rsystem.routes AS r ON tk.route_id = r.id
    WHERE r.train_id = tr_id;
    
    occupancy := (booked_places / capacity) * 100;
    RETURN ROUND(occupancy::numeric, 2);
END;
$$ LANGUAGE plpgsql;



/* Is seat is available */

CREATE OR REPLACE FUNCTION rsystem.is_available(
    r_id INT,
    seat_num VARCHAR(10)
)
RETURNS BOOLEAN AS $$
BEGIN
    RETURN NOT EXISTS (
        SELECT 1 FROM rsystem.tickets
        WHERE route_id = r_id
        AND seat_num = seat_num
    );
END;
$$ LANGUAGE plpgsql;



-- PROCEDURES --

/* Income statement generation */

CREATE OR REPLACE PROCEDURE rsystem.generate_profit_report(
    start_date DATE,
    end_date DATE
) AS $$
DECLARE
    report_row RECORD;
BEGIN
    RAISE NOTICE 'Routes income from % to %:', start_date, end_date;
    
    FOR report_row IN
        SELECT 
            r.id AS route_id,
            s1.city || ' → ' || s2.city AS route_name,
            SUM(tk.price) AS total_profit,
            COUNT(tk.id) AS tickets_sold
        FROM rsystem.tickets AS tk
        JOIN rsystem.routes AS r ON tk.route_id = r.id
        JOIN rsystem.stations AS s1 ON r.start_id = s1.id
        JOIN rsystem.stations AS s2 ON r.destination_id = s2.id
        WHERE tk.purchase_date BETWEEN start_date AND end_date
        GROUP BY r.id, s1.city, s2.city
        ORDER BY total_profit DESC
    LOOP
        RAISE NOTICE 'Route %: Sold tickets - %, Total income - % c.u.',
            report_row.route_name, 
            report_row.tickets_sold,
            report_row.total_profit;
    END LOOP;
END;
$$ LANGUAGE plpgsql;

