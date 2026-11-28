import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'movies_state.dart';

class MoviesCubit extends Cubit<MoviesState> {
  MoviesCubit() : super(MoviesState());

  static const _seats = 35;
  static const _gaps = [0, 6];
  static const _busyCount = 15;

  Future<void> loadSeats() async {
    emit(MoviesState(status: MoviesStatus.loading, seats: _seats, empty: _gaps));
    await Future.delayed(const Duration(seconds: 1));
    if (isClosed) return;
    // Exactly _busyCount distinct busy seats, never on a gap.
    final candidates = [
      for (var i = 0; i < _seats; i++)
        if (!_gaps.contains(i)) i
    ]..shuffle(Random());
    emit(MoviesState(
      status: MoviesStatus.loaded,
      seats: _seats,
      empty: _gaps,
      busy: candidates.take(_busyCount).toList(growable: false),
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
