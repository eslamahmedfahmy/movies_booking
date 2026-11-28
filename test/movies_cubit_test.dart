import 'package:flutter_test/flutter_test.dart';
import 'package:movies_booking/cubit/movies_cubit.dart';

void main() {
  test('loadSeats gives exactly 15 distinct busy seats, none on a gap', () async {
    for (var i = 0; i < 20; i++) {
      final c = MoviesCubit();
      await c.loadSeats();
      expect(c.state.busy.toSet().length, 15);
      expect(c.state.busy.any(c.state.empty.contains), false);
      await c.close();
    }
  });

  test('select toggles a free seat and ignores busy and gap seats', () async {
    final c = MoviesCubit();
    await c.loadSeats();
    final free = List.generate(35, (i) => i).firstWhere((i) => !c.state.busy.contains(i) && !c.state.empty.contains(i));
    c.select(free);
    expect(c.state.selected, [free]);
    c.select(free);
    expect(c.state.selected, isEmpty);
    c.select(c.state.busy.first);
    c.select(c.state.empty.first);
    expect(c.state.selected, isEmpty);
    await c.close();
  });

  test('select does not mutate the previous state', () async {
    final c = MoviesCubit();
    await c.loadSeats();
    final free = List.generate(35, (i) => i).firstWhere((i) => !c.state.busy.contains(i) && !c.state.empty.contains(i));
    final before = c.state;
    c.select(free);
    expect(before.selected, isEmpty);
    await c.close();
  });

  test('book needs at least one seat, price is 8 per seat', () async {
    final c = MoviesCubit();
    await c.loadSeats();
    c.book();
    expect(c.state.status.isBooked, false);
    final free = List.generate(35, (i) => i).where((i) => !c.state.busy.contains(i) && !c.state.empty.contains(i)).take(2).toList();
    free.forEach(c.select);
    expect(c.state.totalPrice, 16);
    c.book();
    expect(c.state.status.isBooked, true);
    await c.close();
  });
}
