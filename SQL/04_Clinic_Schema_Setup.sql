-- Clinics table
CREATE TABLE clinics (
  cid TEXT PRIMARY KEY,
  clinic_name TEXT,
  city TEXT,
  state TEXT,
  country TEXT
);

-- Customers table
CREATE TABLE customer (
  uid TEXT PRIMARY KEY,
  name TEXT,
  mobile TEXT
);

-- Clinic sales table
CREATE TABLE clinic_sales (
  oid TEXT PRIMARY KEY,
  uid TEXT,
  cid TEXT,
  amount NUMERIC NOT NULL,
  datetime TEXT NOT NULL,
  sales_channel TEXT,
  FOREIGN KEY (uid) REFERENCES customer(uid),
  FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- Expenses table
CREATE TABLE expenses (
  eid TEXT PRIMARY KEY,
  cid TEXT,
  description TEXT,
  amount NUMERIC NOT NULL,
  datetime TEXT NOT NULL,
  FOREIGN KEY (cid) REFERENCES clinics(cid)
);
