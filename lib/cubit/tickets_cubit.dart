import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_booking/data/tickets_repository.dart';
import 'package:movies_booking/models/booking_model.dart';

class TicketsCubit extends Cubit<List<Booking>> {
  TicketsCubit(this._repo) : super(const []);

  final TicketsRepository _repo;

  Future<void> load() async => emit(await _repo.load());

  Future<void> add(Booking booking) async {
    final next = [booking, ...state];
    emit(next);
    await _repo.save(next);
  }

  Future<void> clear() async {
    emit(const []);
    await _repo.save(const []);
  }
}
