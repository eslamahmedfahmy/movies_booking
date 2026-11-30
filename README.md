# Movies Booking

A Flutter app for booking cinema seats. Pick a movie, choose a day and showtime, tap your seats, and get a ticket that stays saved on your device.

[![Flutter CI](https://github.com/eslamahmedfahmy/movies_booking/actions/workflows/flutter.yml/badge.svg)](https://github.com/eslamahmedfahmy/movies_booking/actions/workflows/flutter.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

## Screenshots

Taken from the web build (420x860). Some posters show a film icon in the web build because a few image hosts block browsers; on a phone they load normally.

| Home | Movie | Booking |
|---|---|---|
| <img src="docs/screenshots/home.png" width="240"> | <img src="docs/screenshots/movie.png" width="240"> | <img src="docs/screenshots/booking.png" width="240"> |

| Seats picked | Ticket | My tickets |
|---|---|---|
| <img src="docs/screenshots/seats.png" width="240"> | <img src="docs/screenshots/ticket.png" width="240"> | <img src="docs/screenshots/tickets.png" width="240"> |

| Profile |
|---|
| <img src="docs/screenshots/profile.png" width="240"> |

## Features

- Home: a draggable grid of 19 movie posters, search by name (top right).
- Movie page, with price per seat and showtimes.
- Booking: today plus the next 13 days (month ends included, no past days), four showtimes a day (14:00, 17:00, 20:00, 22:30), a 35 seat map with row letters and numbers (A1 to E7).
- Busy seats stay the same for the same day and time. Seats you already booked for that show are shown as taken.
- The Buy button stays off until you pick a seat. Price is $8 per seat.
- Ticket: movie, date, time, seats and total. It is saved on the device and listed in the Tickets tab.
- Profile: number of tickets, total spent, and a button to clear them.
- If a poster link is dead, a film icon is shown instead of an error.

## Run

Needs Flutter 3.27 or newer (Dart 3.6 or newer).

```bash
flutter pub get
flutter run            # pick a device
flutter run -d chrome  # web
```

Release builds on Android need the INTERNET permission, which is now in the main manifest.

## Tests

```bash
flutter test
flutter analyze
```

18 tests:

- `test/movies_cubit_test.dart`: seat rules (15 distinct busy seats, none on a gap, same hall for the same day and time, taken seats, latest pick wins, no taps on busy or gap seats, Buy needs a seat, price).
- `test/tickets_test.dart`: seat labels, date format, saving, reloading and clearing tickets, a damaged saved ticket is skipped.
- `test/flow_test.dart`: no layout overflow at 320x568, 360x640 and 412x915, Buy disabled until a seat is picked, back press without error or saved ticket, full booking to a ticket with the chosen day, time and seats, tabs, search.

## Project structure

```
lib/
  main.dart                  app and ticket storage setup
  constants.dart             price, seat map size, showtimes, days
  models/                    Movie list, Booking, seat labels
  cubit/                     MoviesCubit (seat map and selection), TicketsCubit (saved tickets)
  data/tickets_repository.dart   saves tickets with shared_preferences
  pages/                     home, movie, book_ticket, ticket, tickets, profile
  widgets/                   cards, chips, animations, poster image with fallback
test/                        unit and widget tests
```

## Known limits

- Movies are a fixed list in `lib/models/movie_model.dart`. There is no server, so no real showtimes, ratings or live seat availability. Busy seats are generated, not real.
- Buying only saves a ticket on the device. There is no payment, no account, and tickets are not shared between devices.
- Posters are hotlinked from third-party sites and can break. The home grid builds all cards at once.
- Only tested on web and with Flutter tests. Android, iOS and desktop builds were not run. The Android release uses the debug signing key and the `com.example` application id.

## Verification

- `flutter analyze`: no issues. `flutter test`: 18 tests pass. `flutter build web --release` succeeds.
- CI (`.github/workflows/flutter.yml`) runs analyze, test, a web build and a debug APK build on every push and pull request.
- Not verified: no run on a physical device or emulator, and no iOS or desktop build.

## License

[MIT](LICENSE)
