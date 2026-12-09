-- Production database initialization script (tables + demo data)
-- WARNING: when you change a table here, change it in test_init_db.sql too

CREATE SCHEMA IF NOT EXISTS production;
SET search_path TO production;

-- Movies ----------------------------------
CREATE TABLE IF NOT EXISTS movies (
    id            SERIAL PRIMARY KEY,
    tmdb_id       INTEGER UNIQUE NOT NULL,
    title         VARCHAR(255) NOT NULL,
    description   TEXT,
    duration      SMALLINT,
    released_date DATE,
    rating        NUMERIC(4, 2),
    poster_url    VARCHAR(500)
);

INSERT INTO movies (tmdb_id, title, description, duration, released_date, rating, poster_url) VALUES
(1170608, 'Dune: Part Three',
 'Nearly two decades after he seized control of the Imperium, Paul Atreides is now a ruthless Emperor, and must face the consequences of his reign as old allies return, terrifying new threats emerge, and betrayal lurks in every shadow. Haunted by visions of Imperial collapse and the reappearance of his long-lost love, Paul is drawn into a sweeping conspiracy, with Chani at the heart of its unfolding mystery. As enemies close in, Paul must confront the true cost of power and the fate of those he loves the most.',
 150, '2026-12-15', 0, 'https://image.tmdb.org/t/p/w500/glt0v4I89rMWstDNCaFXc5SNyO1.jpg'),

(1567605, 'Ebenezer',
 'An elderly miser embarks on a supernatural journey after visits from the ghost of his former business partner and the Spirits of Christmas Past, Present, and Yet to Come force him to confront his past and fight for a second chance at happiness.',
 115, '2026-11-11', 0, 'https://image.tmdb.org/t/p/w500/6H2N59jJW1hZEzn2ZdrMvJw5vNI.jpg'),

(1003596, 'Avengers: Doomsday',
 'Beloved heroes from three distinct universes are set on a deadly collision course and face an existential threat unlike anything they''ve ever encountered.',
 165, '2026-12-16', 0, 'https://image.tmdb.org/t/p/w500/jzPwsojjFStf5lR5Nm07w2hH56G.jpg'),

(1255833, 'Whalefall',
 'Following the death of his father, Jay Gardiner goes diving off the central Coast of California in search of his remains, but is swallowed by a massive sperm whale. While trapped inside its belly with only one hour of oxygen left, Jay comes to realize that the hard-earned lessons his father imparted may be the key to his escape.',
 106, '2026-10-14', 6.56, 'https://image.tmdb.org/t/p/w500/vjTYUTgh9nO88i6HZ4YPRhiFL05.jpg'),

(1507877, 'Another Day',
 'Garance is a young actress, but not a star. She manages everything as best she can, valiant, cheerful, a soldier, and she finds in alcohol an unconditional fuel, a source of comfort. Garance changes her life and begins an eight-year journey of moves, work, encounters, parties and anxieties, joys and hardships… An intimate, friendly, and sexual revolution. But she consumes, more and more. Until the very possibility of death…',
 120, '2026-09-23', 7.01, 'https://image.tmdb.org/t/p/w500/xU8iyvhGQQIU9geuFxPbyNquhdX.jpg'),

(1263337, 'Heart of the Beast',
 'After a harrowing plane crash, Special Forces officer James Belmont and his combat dog, Odin, find themselves stranded deep in the Alaskan wilderness. Together, they are forced into a brutal fight for survival against the elements.',
 101, '2026-09-19', 7.31, 'https://image.tmdb.org/t/p/w500/1ApfSA8JTqeha3GTFEY8syV4auq.jpg'),

(1437925, 'Moulin',
 'In June 1943, Jean Moulin, leader of the French Resistance, is arrested while attempting to reunite the forces of the "Armée Secrète." Interrogated by Klaus Barbie, the head of the Gestapo in Lyon, Moulin is drawn into a relentless confrontation.',
 130, '2026-10-28', 6.16, 'https://image.tmdb.org/t/p/w500/f3yopLJXRBcPvgkfRji1jloDrxd.jpg'),

(1381071, 'Godzilla Minus Zero',
 'War reduced Japan to zero, and Godzilla plunged it into minus. Two years have passed since then, and the country has faced agonizing struggles to achieve recovery and finally reclaim its daily life. Just as humanity managed to cling to a hard-won peace, a new threat strikes, crushing hope in an instant. There is no third time. Everything ends here.',
 135, '2026-11-03', 9.50, 'https://image.tmdb.org/t/p/w500/hSmIJluOJmTWvJs4d7kHRxjc8s8.jpg'),

(1300968, 'The Hunger Games: Sunrise on the Reaping',
 'Return to the world of Panem 24 years before the events of The Hunger Games, starting on the morning of the reaping of the 50th Hunger Games, also known as the Second Quarter Quell.',
 159, '2026-11-18', 0, 'https://image.tmdb.org/t/p/w500/jNcZH8yplxttRlf0wwqfGGMKHxX.jpg'),

(1084728, 'Asterix: The Kingdom of Nubia',
 'The irreductible Gauls are turned into harmless children after a rare youth elixir accidentally ends up into the magic potion. To find the antidote and save the village from the Romans attack, Asterix and Obelix embark on a crazy journey to the far away Kingdom of Nubia.',
 86, '2026-12-02', 0, 'https://image.tmdb.org/t/p/w500/mxDsm7jKW1G7LNTtvp1C0ID9gN5.jpg')
ON CONFLICT (tmdb_id) DO NOTHING;

-- Users ----------------------------------
CREATE TABLE IF NOT EXISTS users (
    id            SERIAL PRIMARY KEY,
    username      TEXT NOT NULL UNIQUE,
    email         TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    salt          TEXT NOT NULL,
    first_name    TEXT,
    last_name     TEXT,
    is_admin      BOOLEAN NOT NULL DEFAULT FALSE
);

INSERT INTO users (username, email, password_hash, salt, first_name, last_name, is_admin) VALUES
-- admin password : admin#26
('admin', 'admin@cinema.fr', '82a3977792e4fe40ddb6c4d5a4ecde3dbdc0d35fbcae4d0d1ddcf2386b92b28a', '541bb1e7f6f12049da3370719618d5a4e870f93b77cee0c4bbfd1cd3b028782c5cdb7d5f411bf4ba1b6503503ffecbaddf6f8a6b69cfd27735ae38f2c619319c4f2d6e9dc8ec712032aa29dbbf8e8f08c7a79d911a792c16d21474bb6a5924227a09a7bdb0569951f2f19b1436e7f941db5ac648c319b021b6c44f495f21a29f', 'Admin', 'Admin', TRUE),
-- jury_ensai password : jury_ensai&26
('jury_ensai', 'jury_ensai@example.com', 'e5d5cc8c77710e7d48948413b3fcda57dac68dc70936e2d7742529126e1da022', '40ee6d422d93bbfc1c67d89a32e2b61eb98c0325c8d370ab5d676a1b4f28e0f8618cc8184ac0fdf4a6297957f47c2b001d1964fde962e69b0fa72d18bdccbd71fef628e4103cecea60b947430fd7212a0f8aa066d0e9f200add9536cf056ddf73bfded5c5de7582a75ffd17ac70cd5dd4fb771ad13260397f34a2906dbd02a67', 'Jury', 'ENSAI', FALSE),
-- jury_guest password : jury_guest&26
('jury_guest', 'jury_guest@example.com', '1ed24a073e76c04b61c9987c0f075b89a8500e7669840cba33c6be0e49702434', 'fead2c35c8c2edcf06c2e20fbb72d0ec5fda93364fbb98222f66733499da4c5acef252e765f3cb8197cd6c8591de02b30a0b73e8ff61ec9279f2ae3709001eb5603f1ce0b56d61d39e8a759c473fc0c4dab2dd2d8a04d4d31ca2eef40e8b3bc6ecb2951ecf4b7d093c2a43e4d40d8ee1603a4b96ddb461adf70e14666cb332b0', 'Jury', 'Guest', FALSE)
ON CONFLICT (username) DO NOTHING;

-- Rooms ----------------------------------
CREATE TABLE IF NOT EXISTS rooms (
    id          SERIAL PRIMARY KEY,
    room_number INT NOT NULL UNIQUE,
    capacity    INT NOT NULL CHECK (capacity > 0)
);

INSERT INTO rooms (room_number, capacity) VALUES
(1, 319),
(2, 196),
(3, 155),
(4, 122),
(5, 119),
(6, 80)
ON CONFLICT (room_number) DO NOTHING;

-- Screenings -----------------------------
CREATE TABLE IF NOT EXISTS screenings (
    id         SERIAL PRIMARY KEY,
    movie_id   INT NOT NULL REFERENCES movies(id) ON DELETE CASCADE,
    room_id    INT NOT NULL REFERENCES rooms(id)  ON DELETE CASCADE,
    start_time TIMESTAMPTZ NOT NULL,
    end_time   TIMESTAMPTZ NOT NULL,
    -- Base price of a ticket for this screening, chosen by the administrator when creating the screening
    -- (multiplied by the coefficient of the ticket type)
    base_price NUMERIC(6, 2) NOT NULL CHECK (base_price > 0),
    CHECK (end_time > start_time)
);

-- Daily screenings from 1 November to 31 December 2026
-- Each room has the same slots every day. A movie is only scheduled from its release date on
-- (Godzilla from 3 November, Ebenezer from 11 November, Hunger Games from 18 November,
-- Asterix from 2 December, Dune from 15 December, Avengers from 16 December).
-- The end of a screening (duration + 20 minutes) is always before the next slot of the room.
INSERT INTO screenings (movie_id, room_id, start_time, end_time, base_price)
SELECT m.id,
       r.id,
       (d.day + t.local_time) AT TIME ZONE 'Europe/Paris',
       (d.day + t.local_time) AT TIME ZONE 'Europe/Paris'
           + (m.duration + 20) * INTERVAL '1 minute',
       -- Base price chosen for the demo: 8.00 before 18:00, 10.00 in the evening
       CASE WHEN t.local_time < TIME '18:00' THEN 8.00 ELSE 10.00 END
FROM (VALUES
    -- room_number, tmdb_id, time (Paris)
    (1, 1170608, TIME '10:30'),  -- Dune: Part Three
    (1, 1381071, TIME '14:00'),  -- Godzilla Minus Zero
    (1, 1437925, TIME '17:00'),  -- Moulin
    (1, 1255833, TIME '20:00'),  -- Whalefall

    (2, 1003596, TIME '10:30'),  -- Avengers: Doomsday
    (2, 1507877, TIME '14:00'),  -- Another Day
    (2, 1263337, TIME '16:45'),  -- Heart of the Beast
    (2, 1381071, TIME '19:30'),  -- Godzilla Minus Zero

    (3, 1300968, TIME '10:30'),  -- The Hunger Games
    (3, 1437925, TIME '15:00'),  -- Moulin
    (3, 1255833, TIME '18:00'),  -- Whalefall
    (3, 1507877, TIME '20:30'),  -- Another Day

    (4, 1567605, TIME '10:30'),  -- Ebenezer
    (4, 1263337, TIME '14:30'),  -- Heart of the Beast
    (4, 1381071, TIME '17:00'),  -- Godzilla Minus Zero
    (4, 1437925, TIME '20:00'),  -- Moulin

    (5, 1084728, TIME '10:30'),  -- Asterix: The Kingdom of Nubia
    (5, 1255833, TIME '16:00'),  -- Whalefall
    (5, 1507877, TIME '18:30'),  -- Another Day
    (5, 1263337, TIME '21:15'),  -- Heart of the Beast

    (6, 1567605, TIME '10:30'),  -- Ebenezer
    (6, 1084728, TIME '12:45'),  -- Asterix: The Kingdom of Nubia
    (6, 1263337, TIME '15:00'),  -- Heart of the Beast
    (6, 1255833, TIME '17:30'),  -- Whalefall
    (6, 1437925, TIME '20:00')   -- Moulin
) AS t(room_number, tmdb_id, local_time)
JOIN rooms  r ON r.room_number = t.room_number
JOIN movies m ON m.tmdb_id     = t.tmdb_id
CROSS JOIN (
    -- 61 days: 1 November to 31 December
    SELECT (DATE '2026-11-01' + n) AS day FROM generate_series(0, 60) AS n
) d
WHERE d.day >= m.released_date
  AND NOT EXISTS (
    SELECT 1 FROM screenings s
    WHERE s.room_id = r.id
      AND s.start_time = (d.day + t.local_time) AT TIME ZONE 'Europe/Paris'
);

-- Past screenings (29 to 31 October 2026, already over): needed for the demo reviews,
-- a customer can only review a movie after a screening he booked is over.
INSERT INTO screenings (movie_id, room_id, start_time, end_time, base_price)
SELECT m.id,
       r.id,
       ((DATE '2026-10-29' + t.day_offset) + t.local_time) AT TIME ZONE 'Europe/Paris',
       ((DATE '2026-10-29' + t.day_offset) + t.local_time) AT TIME ZONE 'Europe/Paris'
           + (m.duration + 20) * INTERVAL '1 minute',
       8.00
FROM (VALUES
    -- room_number, tmdb_id, day offset from October 29th, time (Paris)
    (1, 1255833, 0, TIME '10:00'),  -- Whalefall
    (2, 1507877, 0, TIME '10:00'),  -- Another Day
    (3, 1263337, 0, TIME '10:30'),  -- Heart of the Beast
    (4, 1437925, 1, TIME '10:00'),  -- Moulin
    (6, 1507877, 1, TIME '10:00'),  -- Another Day
    (1, 1263337, 2, TIME '10:00')   -- Heart of the Beast
) AS t(room_number, tmdb_id, day_offset, local_time)
JOIN rooms  r ON r.room_number = t.room_number
JOIN movies m ON m.tmdb_id     = t.tmdb_id
WHERE NOT EXISTS (
    SELECT 1 FROM screenings s
    WHERE s.room_id = r.id
      AND s.start_time = ((DATE '2026-10-29' + t.day_offset) + t.local_time) AT TIME ZONE 'Europe/Paris'
);

-- Ticket Types ---------------------------
CREATE TABLE IF NOT EXISTS ticket_types (
    id                  SERIAL PRIMARY KEY,
    name                TEXT NOT NULL UNIQUE,
    price_multiplier    NUMERIC(4, 2),
    active              BOOLEAN
);

-- price paid = base price of the screening x price_multiplier (example for a screening at 10 euros)
INSERT INTO ticket_types (name, price_multiplier, active) VALUES
('Normal', 1.0, TRUE),         -- 10.00 euros
('Child', 0.6, TRUE),          --  6.00 euros
('ENSAI Student', 0.8, TRUE),  --  8.00 euros
('ENSAI Staff', 0.9, TRUE)     --  9.00 euros
ON CONFLICT (name) DO NOTHING;


-- Reservations --------------------------
CREATE TABLE IF NOT EXISTS reservations (
    id               SERIAL PRIMARY KEY,
    customer_id      INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    screening_id     INT NOT NULL REFERENCES screenings(id)  ON DELETE CASCADE,
    ticket_type_id   INT NOT NULL REFERENCES ticket_types(id) ON DELETE CASCADE,
    reserved_at      TIMESTAMPTZ NOT NULL,
    -- Price actually paid (saved at booking time, so that a later change of prices
    -- does not change the revenue of past sales)
    price_paid       NUMERIC(6, 2) NOT NULL
);

INSERT INTO reservations (customer_id, screening_id, ticket_type_id, reserved_at, price_paid)
SELECT u.id,
       s.id,
       tt.id,
       v.reserved_at,
       ROUND(s.base_price * tt.price_multiplier, 2)
FROM (VALUES
    ('jury_ensai',  1, 1381071, 0, TIME '14:00', 'Normal',        TIMESTAMPTZ '2026-11-02 10:15:00+01'),  -- Godzilla
    ('jury_ensai',  1, 1381071, 0, TIME '14:00', 'Child',         TIMESTAMPTZ '2026-11-02 10:16:00+01'),  -- Godzilla
    ('jury_guest',  1, 1381071, 0, TIME '14:00', 'ENSAI Student', TIMESTAMPTZ '2026-11-03 18:40:00+01'),  -- Godzilla
    ('jury_guest',  2, 1381071, 0, TIME '19:30', 'Normal',        TIMESTAMPTZ '2026-11-03 18:42:00+01'),  -- Godzilla

    ('jury_ensai',  1, 1437925, 1, TIME '17:00', 'Normal',        TIMESTAMPTZ '2026-11-02 14:20:00+01'),  -- Moulin
    ('jury_guest',  3, 1437925, 1, TIME '15:00', 'Child',         TIMESTAMPTZ '2026-11-03 11:00:00+01'),  -- Moulin
    ('jury_ensai',  4, 1437925, 2, TIME '20:00', 'Normal',        TIMESTAMPTZ '2026-11-04 16:30:00+01'),  -- Moulin

    ('jury_guest',  1, 1255833, 0, TIME '20:00', 'Normal',        TIMESTAMPTZ '2026-11-02 20:10:00+01'),  -- Whalefall
    ('jury_ensai',  3, 1255833, 1, TIME '18:00', 'ENSAI Student', TIMESTAMPTZ '2026-11-03 09:45:00+01'),  -- Whalefall
    ('jury_guest',  5, 1255833, 2, TIME '16:00', 'ENSAI Staff',   TIMESTAMPTZ '2026-11-04 12:00:00+01'),  -- Whalefall

    ('jury_ensai',  2, 1507877, 0, TIME '14:00', 'Normal',        TIMESTAMPTZ '2026-11-03 08:30:00+01'),  -- Another Day
    ('jury_guest',  3, 1507877, 3, TIME '20:30', 'Normal',        TIMESTAMPTZ '2026-11-04 19:15:00+01'),  -- Another Day

    ('jury_ensai',  2, 1263337, 1, TIME '16:45', 'Child',         TIMESTAMPTZ '2026-11-02 15:00:00+01'),  -- Heart of the Beast
    ('jury_guest',  5, 1263337, 2, TIME '21:15', 'ENSAI Student', TIMESTAMPTZ '2026-11-03 21:00:00+01'),  -- Heart of the Beast
    ('jury_ensai',  6, 1263337, 3, TIME '15:00', 'Normal',        TIMESTAMPTZ '2026-11-04 10:10:00+01')   -- Heart of the Beast
) AS v(username, room_number, tmdb_id, day_offset, local_time, ticket_type, reserved_at)
JOIN users        u  ON u.username    = v.username
JOIN ticket_types tt ON tt.name       = v.ticket_type
JOIN rooms        r  ON r.room_number = v.room_number
JOIN movies       m  ON m.tmdb_id     = v.tmdb_id
JOIN screenings   s  ON s.room_id  = r.id
                    AND s.movie_id = m.id
                    AND s.start_time = ((DATE '2026-11-05' + v.day_offset) + v.local_time) AT TIME ZONE 'Europe/Paris'
WHERE NOT EXISTS (
    SELECT 1 FROM reservations re
    WHERE re.customer_id  = u.id
      AND re.screening_id = s.id
      AND re.ticket_type_id = tt.id
      AND re.reserved_at  = v.reserved_at
);

INSERT INTO reservations (customer_id, screening_id, ticket_type_id, reserved_at, price_paid)
SELECT u.id,
       s.id,
       tt.id,
       v.reserved_at,
       ROUND(s.base_price * tt.price_multiplier, 2)
FROM (VALUES
    -- username, room_number, tmdb_id, day offset from Oct 29th, time (Paris), ticket type, reserved_at
    ('jury_ensai', 1, 1255833, 0, TIME '10:00', 'Normal',        TIMESTAMPTZ '2026-10-27 18:30:00+01'),  -- Whalefall
    ('jury_guest', 1, 1255833, 0, TIME '10:00', 'ENSAI Student', TIMESTAMPTZ '2026-10-27 19:05:00+01'),  -- Whalefall
    ('jury_ensai', 2, 1507877, 0, TIME '10:00', 'Normal',        TIMESTAMPTZ '2026-10-28 09:10:00+01'),  -- Another Day
    ('jury_guest', 3, 1263337, 0, TIME '10:30', 'Child',         TIMESTAMPTZ '2026-10-28 12:40:00+01'),  -- Heart of the Beast
    ('jury_ensai', 4, 1437925, 1, TIME '10:00', 'ENSAI Staff',   TIMESTAMPTZ '2026-10-28 20:15:00+01'),  -- Moulin
    ('jury_guest', 4, 1437925, 1, TIME '10:00', 'Normal',        TIMESTAMPTZ '2026-10-29 08:00:00+01'),  -- Moulin
    ('jury_guest', 6, 1507877, 1, TIME '10:00', 'ENSAI Student', TIMESTAMPTZ '2026-10-29 10:20:00+01'),  -- Another Day
    ('jury_ensai', 1, 1263337, 2, TIME '10:00', 'Normal',        TIMESTAMPTZ '2026-10-30 14:00:00+01')   -- Heart of the Beast
) AS v(username, room_number, tmdb_id, day_offset, local_time, ticket_type, reserved_at)
JOIN users        u  ON u.username    = v.username
JOIN ticket_types tt ON tt.name       = v.ticket_type
JOIN rooms        r  ON r.room_number = v.room_number
JOIN movies       m  ON m.tmdb_id     = v.tmdb_id
JOIN screenings   s  ON s.room_id  = r.id
                    AND s.movie_id = m.id
                    AND s.start_time = ((DATE '2026-10-29' + v.day_offset) + v.local_time) AT TIME ZONE 'Europe/Paris'
WHERE NOT EXISTS (
    SELECT 1 FROM reservations re
    WHERE re.customer_id  = u.id
      AND re.screening_id = s.id
      AND re.ticket_type_id = tt.id
      AND re.reserved_at  = v.reserved_at
);

-- Reservations around the demo date (9 December 2026): bookings made before the demo day,
-- for screenings before and after it, so that a period accounting around the demo
-- shows revenue (the other seed bookings are in October and early November).
-- The 4 last tickets are advance bookings for Dune: Part Three, the release of
-- Dec 15th (the breakdown by screening of request 12 of the Demo targets this movie).
INSERT INTO reservations (customer_id, screening_id, ticket_type_id, reserved_at, price_paid)
SELECT u.id,
       s.id,
       tt.id,
       v.reserved_at,
       ROUND(s.base_price * tt.price_multiplier, 2)
FROM (VALUES
    -- username, room_number, tmdb_id, day offset from Dec 9th, time (Paris), ticket type, reserved_at
    ('jury_ensai',  1, 1381071, -4, TIME '14:00', 'Normal',        TIMESTAMPTZ '2026-12-03 09:30:00+01'),  -- Godzilla, Dec 5
    ('jury_guest',  2, 1381071, -4, TIME '19:30', 'ENSAI Student', TIMESTAMPTZ '2026-12-04 10:15:00+01'),  -- Godzilla, Dec 5
    ('jury_guest',  3, 1300968, -3, TIME '10:30', 'Normal',        TIMESTAMPTZ '2026-12-05 11:00:00+01'),  -- The Hunger Games, Dec 6
    ('jury_ensai',  5, 1255833, -3, TIME '16:00', 'Child',         TIMESTAMPTZ '2026-12-05 16:45:00+01'),  -- Whalefall, Dec 6
    ('jury_guest',  4, 1437925, -2, TIME '20:00', 'Normal',        TIMESTAMPTZ '2026-12-06 12:30:00+01'),  -- Moulin, Dec 7
    ('jury_ensai',  1, 1255833, -2, TIME '20:00', 'ENSAI Staff',   TIMESTAMPTZ '2026-12-06 18:20:00+01'),  -- Whalefall, Dec 7
    ('jury_guest',  6, 1263337, -1, TIME '15:00', 'Child',         TIMESTAMPTZ '2026-12-07 09:00:00+01'),  -- Heart of the Beast, Dec 8
    ('jury_ensai',  2, 1507877, -1, TIME '14:00', 'ENSAI Student', TIMESTAMPTZ '2026-12-07 14:25:00+01'),  -- Another Day, Dec 8

    ('jury_ensai',  1, 1381071,  1, TIME '14:00', 'Normal',        TIMESTAMPTZ '2026-12-08 10:00:00+01'),  -- Godzilla, Dec 10
    ('jury_guest',  3, 1507877,  2, TIME '20:30', 'Normal',        TIMESTAMPTZ '2026-12-08 11:30:00+01'),  -- Another Day, Dec 11
    ('jury_ensai',  5, 1263337,  4, TIME '21:15', 'ENSAI Student', TIMESTAMPTZ '2026-12-08 15:45:00+01'),  -- Heart of the Beast, Dec 13
    ('jury_guest',  4, 1567605,  5, TIME '10:30', 'Child',         TIMESTAMPTZ '2026-12-08 17:10:00+01'),  -- Ebenezer, Dec 14
    ('jury_ensai',  1, 1170608,  6, TIME '10:30', 'Normal',        TIMESTAMPTZ '2026-12-06 15:00:00+01'),  -- Dune: Part Three, Dec 15
    ('jury_guest',  1, 1170608,  7, TIME '10:30', 'ENSAI Student', TIMESTAMPTZ '2026-12-07 18:40:00+01'),  -- Dune: Part Three, Dec 16
    ('jury_ensai',  1, 1170608,  8, TIME '10:30', 'Child',         TIMESTAMPTZ '2026-12-08 09:15:00+01'),  -- Dune: Part Three, Dec 17
    ('jury_guest',  1, 1170608,  9, TIME '10:30', 'ENSAI Staff',   TIMESTAMPTZ '2026-12-08 11:45:00+01')   -- Dune: Part Three, Dec 18
) AS v(username, room_number, tmdb_id, day_offset, local_time, ticket_type, reserved_at)
JOIN users        u  ON u.username    = v.username
JOIN ticket_types tt ON tt.name       = v.ticket_type
JOIN rooms        r  ON r.room_number = v.room_number
JOIN movies       m  ON m.tmdb_id     = v.tmdb_id
JOIN screenings   s  ON s.room_id  = r.id
                    AND s.movie_id = m.id
                    AND s.start_time = ((DATE '2026-12-09' + v.day_offset) + v.local_time) AT TIME ZONE 'Europe/Paris'
WHERE NOT EXISTS (
    SELECT 1 FROM reservations re
    WHERE re.customer_id  = u.id
      AND re.screening_id = s.id
      AND re.ticket_type_id = tt.id
      AND re.reserved_at  = v.reserved_at
);

-- Reviews --------------------------------
CREATE TABLE IF NOT EXISTS reviews (
    id          SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES users(id)  ON DELETE CASCADE,
    movie_id    INT NOT NULL REFERENCES movies(id) ON DELETE CASCADE,
    rating      SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 10),
    comment     TEXT,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    -- one review per customer and per movie
    UNIQUE (customer_id, movie_id)
);

INSERT INTO reviews (customer_id, movie_id, rating, comment, created_at)
SELECT u.id, m.id, v.rating, v.comment, v.created_at
FROM (VALUES
    ('jury_ensai', 1255833, 8, 'Tense and moving, the dive scenes are stunning.',         TIMESTAMPTZ '2026-10-29 18:00:00+01'),  -- Whalefall
    ('jury_guest', 1255833, 6, 'A good survival thriller, but a bit too long.',           TIMESTAMPTZ '2026-10-30 09:30:00+01'),  -- Whalefall
    ('jury_ensai', 1507877, 7, 'A sincere and touching portrait.',                        TIMESTAMPTZ '2026-10-30 20:00:00+01'),  -- Another Day
    ('jury_guest', 1507877, 9, 'Great performance by the lead actress.',                  TIMESTAMPTZ '2026-11-01 11:00:00+01'),  -- Another Day
    ('jury_guest', 1263337, 7, 'A nice story between a soldier and his dog.',             TIMESTAMPTZ '2026-10-29 14:00:00+01'),  -- Heart of the Beast
    ('jury_ensai', 1263337, 6, NULL,                                                      TIMESTAMPTZ '2026-11-01 16:00:00+01'),  -- Heart of the Beast
    ('jury_ensai', 1437925, 8, 'Gripping and well acted, the interrogation is powerful.', TIMESTAMPTZ '2026-10-30 18:30:00+01'),  -- Moulin
    ('jury_guest', 1437925, 9, 'An important piece of French history, very well told.',   TIMESTAMPTZ '2026-10-31 10:00:00+01')   -- Moulin
) AS v(username, tmdb_id, rating, comment, created_at)
JOIN users  u ON u.username = v.username
JOIN movies m ON m.tmdb_id  = v.tmdb_id
ON CONFLICT (customer_id, movie_id) DO NOTHING;