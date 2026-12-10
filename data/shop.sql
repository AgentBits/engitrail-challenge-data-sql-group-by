-- A small made-up shop. Money is in cents so sums never have rounding errors.
CREATE TABLE customers (
  customer_id INTEGER PRIMARY KEY,
  name        TEXT NOT NULL,
  email       TEXT NOT NULL
);

CREATE TABLE products (
  product_id  INTEGER PRIMARY KEY,
  name        TEXT NOT NULL,
  price_cents INTEGER NOT NULL
);

CREATE TABLE orders (
  order_id       INTEGER PRIMARY KEY,
  customer_id    INTEGER NOT NULL REFERENCES customers (customer_id),
  ordered_at     TEXT NOT NULL,    -- ISO 8601, UTC
  status         TEXT NOT NULL,    -- 'pending', 'paid', 'cancelled', 'refunded'
  total_cents    INTEGER NOT NULL,
  discount_cents INTEGER,          -- NULL means no discount was given
  coupon_code    TEXT              -- NULL means no coupon was used
);

CREATE TABLE reviews (
  review_id   INTEGER PRIMARY KEY,
  product_id  INTEGER NOT NULL REFERENCES products (product_id),
  customer_id INTEGER NOT NULL REFERENCES customers (customer_id),
  rating      INTEGER,             -- 1 to 5 stars; NULL when the reviewer wrote text but gave no stars
  body        TEXT NOT NULL
);

INSERT INTO customers VALUES
  (1, 'Amara Okafor', 'amara@example.com'),
  (2, 'Ben Carter',   'ben@example.com'),
  (3, 'Chen Wei',     'chen@example.com'),
  (4, 'Diya Patel',   'diya@example.com'),
  (5, 'Elena Rossi',  'elena@example.com'),
  (6, 'Femi Adeyemi', 'femi@example.com'),
  (7, 'Grace Lee',    'grace@example.com'),
  (8, 'Hugo Martin',  'hugo@example.com');

INSERT INTO products VALUES
  (1, 'Blue Mug',     850),
  (2, 'Notebook A5',  450),
  (3, 'Desk Lamp',    2999),
  (4, 'Pencil Set',   450),
  (5, 'Water Bottle', 1250),
  (6, 'Bookmark',     99);

INSERT INTO orders VALUES
  (1,  1, '2026-09-03T10:00:00Z', 'paid',      2400, NULL, NULL),
  (2,  2, '2026-09-08T12:30:00Z', 'paid',      1850, 200,  'WELCOME10'),
  (3,  1, '2026-09-15T09:10:00Z', 'paid',      3100, NULL, NULL),
  (4,  3, '2026-09-21T18:45:00Z', 'cancelled', 990,  NULL, NULL),
  (5,  4, '2026-10-02T08:00:00Z', 'paid',      5200, 500,  'AUTUMN5'),
  (6,  1, '2026-10-05T14:20:00Z', 'paid',      1500, NULL, NULL),
  (7,  2, '2026-10-09T11:11:00Z', 'pending',   760,  NULL, NULL),
  (8,  4, '2026-10-14T16:00:00Z', 'paid',      2750, 250,  'AUTUMN5'),
  (9,  5, '2026-10-20T19:30:00Z', 'refunded',  4100, 0,    NULL),
  (10, 4, '2026-10-28T07:45:00Z', 'paid',      1999, NULL, NULL),
  (11, 2, '2026-11-01T13:00:00Z', 'paid',      3300, 300,  'WELCOME10'),
  (12, 6, '2026-11-04T10:05:00Z', 'paid',      1200, NULL, NULL),
  (13, 2, '2026-11-10T15:40:00Z', 'paid',      2600, NULL, NULL),
  (14, 7, '2026-11-12T20:00:00Z', 'cancelled', 1450, 150,  'BLACKFRI'),
  (15, 6, '2026-11-18T09:30:00Z', 'paid',      980,  NULL, NULL),
  (16, 3, '2026-11-25T17:15:00Z', 'pending',   2200, NULL, 'BLACKFRI'),
  (17, 6, '2026-11-29T11:00:00Z', 'cancelled', 640,  NULL, NULL);

INSERT INTO reviews VALUES
  (1,  1, 1, 5,    'Holds a lot of tea.'),
  (2,  1, 2, 4,    'Nice colour.'),
  (3,  1, 3, NULL, 'Arrived quickly.'),
  (4,  2, 1, 3,    'Paper is a bit thin.'),
  (5,  2, 4, NULL, 'Bought two.'),
  (6,  2, 5, 4,    'Good value.'),
  (7,  3, 2, NULL, 'Still deciding.'),
  (8,  3, 6, NULL, 'Gift for my dad.'),
  (9,  4, 3, 5,    'Sharp and bright.'),
  (10, 4, 4, 4,    'Does the job.'),
  (11, 4, 7, 4,    'Solid set.'),
  (12, 5, 1, 2,    'The lid leaks.');
