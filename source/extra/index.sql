/* Rationale: Primary queries to rsystem.routes will be directed to search for routes between stations of interest */

CREATE INDEX routes_start_destination ON rsystem.routes(start_id, destination_id);



/* Rationale: Primary queries to rsystem.tickets will be directed to search for passenger-route pairs */

CREATE INDEX tickets_passg_route ON rsystem.tickets(passg_id, route_id);
