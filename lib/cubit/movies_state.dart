part of 'movies_cubit.dart';

enum MoviesStatus {
  initial,
  loading,
  loaded,
  booked;

  bool get isInitial => this == MoviesStatus.initial;
  bool get isLoading => this == MoviesStatus.loading;
  bool get isLoaded => this == MoviesStatus.loaded;
  bool get isBooked => this == MoviesStatus.booked;
}

class MoviesState {
  MoviesState({
    this.status = MoviesStatus.initial,
    this.seats = 0,
    this.empty = const [],
    this.busy = const [],
    this.selected = const [],
    DateTime? date,
    this.time = defaultShowTime,
  }) : date = date ?? _today();

  final MoviesStatus status;
  final int seats;
  final List<int> empty;
  final List<int> busy;
  final List<int> selected;
  final DateTime date;
  final String time;

  static DateTime _today() {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  int get totalSelected => selected.length;
  int get totalPrice => totalSelected * pricePerSeat;

  MoviesState copyWith({
    MoviesStatus? status,
    int? seats,
    List<int>? empty,
    List<int>? busy,
    List<int>? selected,
    DateTime? date,
    String? time,
  }) {
    return MoviesState(
      status: status ?? this.status,
      seats: seats ?? this.seats,
      empty: empty ?? this.empty,
      busy: busy ?? this.busy,
      selected: selected ?? this.selected,
      date: date ?? this.date,
      time: time ?? this.time,
    );
  }
}
