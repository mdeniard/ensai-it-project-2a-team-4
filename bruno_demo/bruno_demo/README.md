# Cinema API - live demo & appendix (Bruno)

This Bruno collection contains the live API demo in two parts:

1. **Demo** - the 12 main steps shown during the oral defense (customer journey, review, admin import, screening and accounting)
2. **Appendix** - all the other routes of the API, grouped by category (Users, Movies,
   Screenings, Rooms, Reservations & tickets, Reviews, Accounting, Security), to answer
   the questions of the jury

## Before the demo

1. Start the application: `pdm start` (the API is then on <http://localhost:8000>)
2. Reset the database so that the screenings are in the future: run
   `Appendix/09 Reset` (requests 1-2) in Bruno, or in a terminal:
   `pdm run python -m src.App.Reset_database` (type `yes`)
3. Make sure `TMDB_API_KEY` is in your `.env` (needed by Demo 2-3)
4. In Bruno: open this folder as a collection and select the **local** environment

## Part 1 - the Demo (oral defense)

Right-click the **Demo** folder > **Run** (random order must be OFF).
The 18 requests run in the order of their number:

| # | Request                      | What it shows |
|---|------------------------------|---------------|
| 1 | Login admin                  | the admin part of the demo starts (the token lasts 10 minutes) |
| 2 | Search a movie on TMDB       | `GET /admin/movies/search` - "dune part two", 2024 (needs TMDB_API_KEY) |
| 3 | Import the movie             | `POST /admin/movies/import/{tmdb_id}` - the movie gets an id in our database (201 the first time, 409 after) |
| 4 | Create a screening           | `POST /admin/screenings/` - the end time is computed by the server (start + duration + 20 min), random room and day |
| 5 | Overlapping screening (409)  | the same room is booked twice on the same slot: 409 |
| 6 | Login jury_ensai             | the customer part of the demo starts (the two jury accounts book the same screening: one at the special price, one at the normal price) |
| 7 | Upcoming screenings          | the public schedule of the movie (`GET /screenings/?movie_id`) |
| 8 | Book at the ENSAI student price | `POST /reservations/` with ticket type 3, the special price (price paid = base price x 0.8) |
| 9 | Login jury_guest             | the second jury account |
| 10 | Book at the normal price     | `POST /reservations/` with ticket type 1 (price paid = base price x 1.0) - the same screening as request 8, at the normal price |
| 11 | Screening already started    | booking a past screening by id: 409 |
| 12 | Show my reservations         | `GET /reservations/me` - the new ticket is there |
| 13 | Login admin again            | a fresh admin token for the accounting part (the one of request 1 may have expired: tokens last 10 minutes) |
| 14 | Get the accounts             | `GET /admin/accounting/movies/{id}` - the two tickets of the jury are already counted |
| 15 | Breakdown by screening       | `GET /admin/accounting/movies/{id}/details` on Dune: Part Three (the Dec 15 release): 17 screenings, 4 with advance tickets already sold (26.40 euros) |
| 16 | Delete the screening the jury booked | `DELETE /admin/screenings/{id}?confirm=true` - 409: a screening with sold tickets cannot be deleted (the sales stay in the accounting) |
| 17 | Login jury_guest again       | a fresh token for the last request (the demo may have taken more than 10 minutes) |
| 18 | Admin route as a customer    | jury_guest (a customer) calls an admin route: 403 "Admin privileges required" |

## Part 2 - the Appendix (questions and answers)

When the jury asks about a feature, open the matching category folder and run it.
**Every folder is self-contained: it starts with its own login(s)**, so you can run any
folder on its own, at any time (tokens last 10 minutes).

The **00 Setup** folder is optional: it refreshes the tokens and collects the ids of the
seed data in the environment. You only need it if the database has drifted from its initial
state (the requests otherwise fall back to the seed ids, valid right after a reset).

### The categories

| Folder | What is inside |
|--------|----------------|
| `00 Setup` | logins (jury_ensai, admin) + collection of the seed ids (movies, screenings, rooms, ticket types, a reservation) |
| `01 Users` | my profile (get/update), the full lifecycle of a new user (register, login, update, change password, delete), duplicate username (409), short password (400), list of the users (admin) |
| `02 Movies` | movie by id, the admin catalogue (create by hand, update, delete) + the 404/409 cases |
| `03 Screenings` | the public schedule (all, by day, by movie, by movie and day, past screenings), the admin creation/deletion + the 404/409 cases (unknown movie or room, base price 0, overlapping slot) |
| `04 Rooms` | rooms (all, by id, schedule of a room), the admin create/update/delete + the 404/409 cases (number already used, capacity 0) |
| `05 Reservations & tickets` | booking (a Child ticket with its computed price), my reservations, the booking 404/409 cases (unknown screening or ticket type, screening already started, inactive ticket type), the ticket types (public list, admin list, create, deactivate, delete) |
| `06 Reviews` | the reviews of a movie, my review (delete, write back), one review per movie (409), rating out of range (422), the throwaway customer who reviews a movie not seen (409), the moderation pair (admin deletes, jury_ensai re-writes) |
| `07 Accounting` | revenue by movie, per screening, by period (one movie, several movies, all the movies) + the 400/404 cases |
| `08 Security` | the authentication ladder: 401 (no token, wrong password, unknown user), 403 (fake token, customer on an admin route) |
| `09 Reset` | the database reset (admin endpoint `POST /admin/reset`): erases all the data and restores the seed state |

### Question → where to look

| Question of the jury | Where to look |
|----------------------|---------------|
| "How do you protect the routes?" | `08 Security` (401/403), Demo 18 (a customer on an admin route) and Demo 1-6 (the JWT) |
| "What can a customer do?" | `01 Users` (profile), `05 Reservations & tickets` (booking), `06 Reviews` |
| "Show me the public data" | `02 Movies` request 2, `03 Screenings` requests 2-6, `04 Rooms` requests 2-5, `05` request 11, `06` request 3 |
| "How does the review system work?" | `06 Reviews`: 5-6 (delete a review, write it back), 7 (twice = 409), 12 (movie not seen = 409), 15-16 (moderation) |
| "Can a user change its password?" | `01 Users` requests 8-10 (wrong password = 403, change it, log in with the new one) |
| "What happens to a deleted account?" | `01 Users` requests 11-13 (delete without confirm = 409, delete = 204, old token = 404) |
| "What can an administrator do?" | `02` (catalog), `03` (screenings), `04` (rooms), `05` (ticket types), `06` requests 15-16 (moderation), `07` (accounting) |
| "How do you book a ticket?" | `05 Reservations & tickets` request 4 (a Child ticket: price = base price x 0.6, computed and stored) |
| "Can jury_guest read the reservations of jury_ensai?" | `05` request 7: no, 404 (a customer only sees his own reservations) |
| "Show me the accounting" | `07 Accounting`: the seed data has 4 tickets of Godzilla reserved in early November (29.20 euros) and 16 tickets reserved Dec 3-8 for screenings before and after Dec 9 (116.20 euros - ask for the period Dec 1 to Dec 9) |
| "How do you handle the errors?" | the error cases are in each category (404, 409, 400, 422) and in `08 Security` (401, 403): run a folder, every test is green = every error is handled |
| "Can you start from a clean state?" | `09 Reset`: login admin (1), reset the database (2) - everything is back to the seed state, then re-run the logins |

### Notes

- Every folder logs in by itself (the first request(s)): `01` (jury_ensai + admin), `02`, `03`,
  `04` and `07` (admin), `05` (jury_ensai + admin + jury_guest), `06` (jury_ensai + admin), `08` (admin + jury_ensai).
  `09 Reset` logs in as admin (request 1) then resets the database (request 2):
  it erases all the data and restores the seed state - use it between two runs
  of the demo.
- `01` (the lifecycle user), `02` (the movie), `03` (the screening), `04` (the room) and
  `05` (the ticket type) create their own data and delete it at the end of the folder,
  or use a unique value each run: they can be run any number of times.
- `06 Reviews` ends with jury_ensai having a review of Whalefall (the state of the seed data),
  and the moderation pair 15-16 keeps this state: run them as a pair.
- The update-profile requests (`01` requests 4 and 7) return 200 with only the public
  fields of a user (id and username): the names are updated in the database but are never
  sent back by the API.
- The error requests intentionally "fail": the tests expect the error (400, 401, 403, 404,
  409, 422). The 422 of `06` request 8 is the body validation of FastAPI (Pydantic),
  the 400/401/403/404/409 are raised by the services.
- The read-only requests are spread over `00 Setup`, `02` (request 2), `03` (2-6), `04`
  (2-5), `05` (5, 11) and `06` (3, 4, 9).
- The seed ids used as fallbacks (movie 8, room 1, ...) are the ones of the database right
  after a reset; the requests always prefer the ids collected by `00 Setup`.
