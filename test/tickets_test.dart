import 'package:flutter_test/flutter_test.dart';
import 'package:movies_booking/cubit/tickets_cubit.dart';
import 'package:movies_booking/data/tickets_repository.dart';
import 'package:movies_booking/models/booking_model.dart';
import 'package:movies_booking/models/movie_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('seat labels and date format', () {
    expect(seatLabel(0), 'A1');
    expect(seatLabel(7), 'B1');
    expect(seatLabel(34), 'E7');
    expect(formatDate(DateTime(2026, 11, 29)), 'Nov 29');
  });

  test('tickets are saved, reloaded and cleared', () async {
    SharedPreferences.setMockInitialValues({});
    final b = Booking(id: '1', movie: movies.first, date: DateTime(2026, 12, 1), time: '20:00', seats: [8, 9]);
    final c = TicketsCubit(TicketsRepository());
    await c.add(b);
    final again = TicketsCubit(TicketsRepository());
    await again.load();
    expect(again.state.length, 1);
    expect(again.state.first.seats, [8, 9]);
    expect(again.state.first.total, 16);
    expect(again.state.first.date, DateTime(2026, 12, 1));
    await again.clear();
    final empty = TicketsCubit(TicketsRepository());
    await empty.load();
    expect(empty.state, isEmpty);
  });

  test('a damaged saved ticket is skipped, not fatal', () async {
    SharedPreferences.setMockInitialValues({
      'tickets': ['not json']
    });
    final c = TicketsCubit(TicketsRepository());
    await c.load();
    expect(c.state, isEmpty);
  });
}
