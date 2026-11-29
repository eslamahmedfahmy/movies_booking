import 'package:flutter_test/flutter_test.dart';
import 'package:movies_booking/cubit/movies_cubit.dart';

List<int> freeSeats(MoviesCubit c) =>
    List.generate(35, (i) => i).where((i) => !c.state.busy.contains(i) && !c.state.empty.contains(i)).toList();

void main() {
  test('loadSeats gives exactly 15 distinct busy seats, none on a gap', () async {
    final c = MoviesCubit();
    await c.loadSeats();
    expect(c.state.busy.toSet().length, 15);
    expect(c.state.busy.any(c.state.empty.contains), false);
    await c.close();
  });

  test('same day and time give the same hall, another time can differ', () async {
    final c = MoviesCubit();
    final day = DateTime(2030, 1, 5);
    await c.loadSeats(date: day, time: '20:00');
    final a = List.of(c.state.busy);
    await c.loadSeats(date: day, time: '20:00');
    expect(c.state.busy, a);
    await c.loadSeats(date: day, time: '14:00');
    expect(c.state.busy.toString() == a.toString(), false);
    await c.close();
  });

  test('seats taken by earlier tickets are busy', () async {
    final c = MoviesCubit(takenSeats: (d, t) => {1, 2});
    await c.loadSeats();
    expect(c.state.busy.toSet().containsAll([1, 2]), true);
    await c.close();
  });

  test('the latest picked day wins when picks overlap', () async {
    final c = MoviesCubit();
    final first = c.loadSeats(date: DateTime(2030, 1, 5));
    final second = c.loadSeats(date: DateTime(2030, 1, 6));
    await Future.wait([first, second]);
    expect(c.state.date, DateTime(2030, 1, 6));
    await c.close();
  });

  test('select toggles a free seat and ignores busy, gap and loading taps', () async {
    final c = MoviesCubit();
    final pending = c.loadSeats();
    c.select(3); // still loading
    expect(c.state.selected, isEmpty);
    await pending;
    final free = freeSeats(c).first;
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
    final before = c.state;
    c.select(freeSeats(c).first);
    expect(before.selected, isEmpty);
    await c.close();
  });

  test('book needs a seat; price is 8 per seat', () async {
    final c = MoviesCubit();
    await c.loadSeats();
    c.book();
    expect(c.state.status.isBooked, false);
    freeSeats(c).take(2).forEach(c.select);
    expect(c.state.totalPrice, 16);
    c.book();
    expect(c.state.status.isBooked, true);
    await c.close();
  });
}
