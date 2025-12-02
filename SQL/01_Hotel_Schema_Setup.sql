CREATE TABLE users (
  user_id TEXT PRIMARY KEY,
  name TEXT,
  phone_number TEXT,
  mail_id TEXT,
  billing_address TEXT
);

CREATE TABLE bookings (
  booking_id TEXT PRIMARY KEY,
  booking_date TEXT NOT NULL,
  room_no TEXT NOT NULL,
  user_id TEXT NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items (
  item_id TEXT PRIMARY KEY,
  item_name TEXT NOT NULL,
  item_rate NUMERIC NOT NULL
);

CREATE TABLE booking_commercials (
  id TEXT PRIMARY KEY,
  booking_id TEXT NOT NULL,
  bill_id TEXT NOT NULL,
  bill_date TEXT NOT NULL,
  item_id TEXT NOT NULL,
  item_quantity NUMERIC NOT NULL,
  FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
  FOREIGN KEY (item_id) REFERENCES items(item_id)
);
