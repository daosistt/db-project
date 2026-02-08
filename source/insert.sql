/* Insert data into "rsystem.stations" */

COPY rsystem.stations (country, city, tracks_num)
FROM '<full_path>/data/stations.csv'
DELIMITER ','
CSV HEADER;

--\copy rsystem.stations (country, city, tracks_num) FROM '<full_path>/data/stations.csv' DELIMITER ',' CSV HEADER;



/* Insert data into "rsystem.trains" */

COPY rsystem.trains (type, wagons_num, capacity)
FROM '<full_path>/data/trains.csv'
DELIMITER ','
CSV HEADER;

--\copy rsystem.trains (type, wagons_num, capacity) FROM '<full_path>/data/trains.csv' DELIMITER ',' CSV HEADER;



/* Insert data into "rsystem.routes" */

COPY rsystem.routes (start_id, destination_id, departure_time, arrival_time, train_id)
FROM '<full_path>/data/routes.csv'
DELIMITER ','
CSV HEADER;

--\copy rsystem.routes (start_id, destination_id, departure_time, arrival_time, train_id) FROM '<full_path>/data/routes.csv' DELIMITER ',' CSV HEADER;


/* Insert data into "rsystem.railways" */

COPY rsystem.railways (id_first, id_second, distance)
FROM '<full_path>/data/railways.csv'
DELIMITER ','
CSV HEADER;

--\copy rsystem.railways (id_first, id_second, distance) FROM '<full_path>/data/railways.csv' DELIMITER ',' CSV HEADER;



/* Insert data into "rsystem.companies" */

COPY rsystem.companies (name, country, regestr_date, contract_duration)
FROM '<full_path>/data/companies.csv'
DELIMITER ','
CSV HEADER;

--\copy rsystem.companies (name, country, regestr_date, contract_duration) FROM '<full_path>/data/companies.csv' DELIMITER ',' CSV HEADER;



/* Insert data into "rsystem.products" */

COPY rsystem.products (type, weight, profit)
FROM '<full_path>/data/products.csv'
DELIMITER ','
CSV HEADER;

--\copy rsystem.products (type, weight, profit) FROM '<full_path>/data/products.csv' DELIMITER ',' CSV HEADER;



/* Insert data into "rsystem.company_routes" */

COPY rsystem.company_routes (company_id, route_id, product_id)
FROM '<full_path>/data/company_routes.csv'
DELIMITER ','
CSV HEADER;

--\copy rsystem.company_routes (company_id, route_id, product_id) FROM '<full_path>/data/company_routes.csv' DELIMITER ',' CSV HEADER;



/* Insert data into "rsystem.passengers" */

COPY rsystem.passengers (passport, name, age, route_id)
FROM '<full_path>/data/passengers.csv'
DELIMITER ','
CSV HEADER;

--\copy rsystem.passengers (passport, name, age, route_id) FROM '<full_path>/data/passengers.csv' DELIMITER ',' CSV HEADER;



/* Insert data into "rsystem.tickets" */

COPY rsystem.tickets (passg_id, route_id, price, seat_number, purchase_date)
FROM '<full_path>/data/tickets.csv'
DELIMITER ','
CSV HEADER;

--\copy rsystem.tickets (passg_id, route_id, price, seat_number, purchase_date) FROM '<full_path>/data/tickets.csv' DELIMITER ',' CSV HEADER;
