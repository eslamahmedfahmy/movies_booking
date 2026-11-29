import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_booking/constants.dart';

part 'movies_state.dart';

class MoviesCubit extends Cubit<MoviesState> {
  MoviesCubit({this.takenSeats}) : super(MoviesState());

  /// Seats already booked by this user for a day and time (from saved tickets).
  final Set<int> Function(DateTime date, String time)? takenSeats;

  int _loadId = 0;

  /// Loads the seat map for a day and showtime. The busy seats are random but
  /// stay the same for the same day and time, so going back to a showtime
  /// shows the same hall.
  Future<void> loadSeats({DateTime? date, String? time}) async {
    final id = ++_loadId;
    final day = date ?? state.date;
    final at = time ?? state.time;
    emit(MoviesState(status: MoviesStatus.loading, seats: totalSeats, empty: gapSeats, date: day, time: at));
    await Future.delayed(const Duration(seconds: 1));
    if (isClosed || id != _loadId) return; // a newer day or time was picked meanwhile
    final seed = day.year * 10000 + day.month * 100 + day.day + at.codeUnits.fold<int>(0, (a, b) => a * 31 + b);
    final candidates = [
      for (var i = 0; i < totalSeats; i++)
        if (!gapSeats.contains(i)) i
    ]..shuffle(Random(seed));
    emit(MoviesState(
      status: MoviesStatus.loaded,
      seats: totalSeats,
      empty: gapSeats,
      busy: {...candidates.take(busySeatCount), ...?takenSeats?.call(day, at)}.toList(growable: false),
      date: day,
      time: at,
    ));
  }

  void select(int index) {
    if (!state.status.isLoaded) return;
    if (state.busy.contains(index) || state.empty.contains(index)) return;
    // New list each time so earlier states are never mutated.
    final next = List<int>.of(state.selected);
    if (!next.remove(index)) next.add(index);
    emit(state.copyWith(selected: next));
  }

  void book() {
    if (state.selected.isEmpty) return;
    emit(state.copyWith(status: MoviesStatus.booked));
  }
}
