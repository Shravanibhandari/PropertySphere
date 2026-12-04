CREATE EXTENSION IF NOT EXISTS btree_gist;
CREATE TABLE units(id serial PRIMARY KEY,owner text NOT NULL,title text NOT NULL,city text NOT NULL,kind text NOT NULL,rent integer CHECK(rent>0),area integer CHECK(area>0),lat float NOT NULL,lon float NOT NULL);
CREATE TABLE applications(id serial PRIMARY KEY,unit_id int REFERENCES units,tenant text NOT NULL,status text DEFAULT 'pending',UNIQUE(unit_id,tenant));
CREATE TABLE leases(id serial PRIMARY KEY,application_id int UNIQUE REFERENCES applications,unit_id int REFERENCES units,tenant text NOT NULL,start_date date NOT NULL,end_date date NOT NULL,rent int NOT NULL,deposit int NOT NULL CHECK(deposit>=0),CHECK(end_date>start_date),EXCLUDE USING gist(unit_id WITH =,daterange(start_date,end_date,'[)') WITH &&));
CREATE TABLE inquiries(id serial PRIMARY KEY,unit_id int REFERENCES units,tenant text,message text NOT NULL,visit date);
CREATE TABLE rent(id serial PRIMARY KEY,lease_id int REFERENCES leases,due date,amount int CHECK(amount>0),paid boolean DEFAULT false,reference text UNIQUE,UNIQUE(lease_id,due));
CREATE TABLE maintenance(id serial PRIMARY KEY,lease_id int REFERENCES leases,description text NOT NULL,status text DEFAULT 'open',cost int DEFAULT 0 CHECK(cost>=0));
CREATE TABLE documents(id serial PRIMARY KEY,lease_id int REFERENCES leases,name text,content text);
INSERT INTO units(owner,title,city,kind,rent,area,lat,lon) VALUES ('owner','The Emerald Residences','Pune','Apartment',28000,1100,18.52,73.85),('owner','Palm Grove Villa','Nagpur','Villa',45000,2200,21.14,79.08),('owner','Skyline Business Suites','Mumbai','Office',65000,1500,19.07,72.87),('owner2','Urban Nest Studio','Pune','Studio',15000,500,18.55,73.90);
