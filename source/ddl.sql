CREATE SCHEMA IF NOT EXISTS rsystem;

CREATE TABLE IF NOT EXISTS rsystem.stations (
    id serial PRIMARY KEY,
    country varchar(50),
    city varchar(50),
    tracks_num smallint
);

CREATE TABLE IF NOT EXISTS rsystem.routes (
    id serial PRIMARY KEY,
    start_id int,
    destination_id int,
    departure_time timestamp,
    arrival_time timestamp,
    train_id int,
    valid_from timestamp
);

ALTER TABLE rsystem.routes ALTER COLUMN valid_from SET DEFAULT NOW();

CREATE TABLE IF NOT EXISTS rsystem.trains (
    id serial PRIMARY KEY,
    type varchar(50),
    wagons_num smallint,
    capacity float4
);

CREATE TABLE IF NOT EXISTS rsystem.railways (
  id serial PRIMARY KEY,
  id_first int,
  id_second int,
  distance float4
);

CREATE TABLE IF NOT EXISTS rsystem.passengers (
    id serial PRIMARY KEY,
    passport int,
    name varchar(50),
    age smallint,
    route_id int
);

CREATE TABLE IF NOT EXISTS rsystem.tickets (
    id serial PRIMARY KEY,
    passg_id int,
    route_id int,
    price smallint,
    seat_number varchar(10),
    purchase_date date
);

CREATE TABLE IF NOT EXISTS rsystem.companies (
    id serial PRIMARY KEY,
    name varchar(50),
    country varchar(50),
    regestr_date date,
    contract_duration smallint
);

CREATE TABLE IF NOT EXISTS rsystem.company_routes (
    company_id int,
    route_id int,
    product_id int
);

CREATE TABLE IF NOT EXISTS rsystem.products (
    id serial PRIMARY KEY,
    type varchar(50),
    weight float4,
    profit float4
);



-- SCD 4 --

CREATE TABLE IF NOT EXISTS rsystem.routes_history (
    id serial,
    start_id int,
    destination_id int,
    departure_time timestamp,
    arrival_time timestamp,
    train_id int,
    valid_from timestamp,
    valid_to timestamp,

    PRIMARY KEY(id, valid_from)
);



-- Keys --

ALTER TABLE rsystem.routes ADD FOREIGN KEY (start_id) REFERENCES rsystem.stations (id) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE rsystem.routes ADD FOREIGN KEY (destination_id) REFERENCES rsystem.stations (id) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE rsystem.routes ADD FOREIGN KEY (train_id) REFERENCES rsystem.trains (id) ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE rsystem.railways ADD FOREIGN KEY (id_first) REFERENCES rsystem.stations (id);

ALTER TABLE rsystem.railways ADD FOREIGN KEY (id_second) REFERENCES rsystem.stations (id);

ALTER TABLE rsystem.passengers ADD FOREIGN KEY (route_id) REFERENCES rsystem.routes (id);

ALTER TABLE rsystem.tickets ADD FOREIGN KEY (passg_id) REFERENCES rsystem.passengers (id) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE rsystem.tickets ADD FOREIGN KEY (route_id) REFERENCES rsystem.routes (id) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE rsystem.company_routes ADD FOREIGN KEY (company_id) REFERENCES rsystem.companies (id) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE rsystem.company_routes ADD FOREIGN KEY (route_id) REFERENCES rsystem.routes (id) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE rsystem.company_routes ADD FOREIGN KEY (product_id) REFERENCES rsystem.products (id) ON DELETE CASCADE ON UPDATE CASCADE;
