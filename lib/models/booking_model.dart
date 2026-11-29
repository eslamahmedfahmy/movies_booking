import 'package:movies_booking/constants.dart';
import 'package:movies_booking/models/movie_model.dart';

/// Everything the ticket page needs, returned by the booking page.
class Booking {
  const Booking({
    required this.id,
    required this.movie,
    required this.date,
    required this.time,
    required this.seats,
    this.pricePerSeatPaid = pricePerSeat,
  });

  final String id;
  final Movie movie;
  final DateTime date;
  final String time;
  final List<int> seats;
  final int pricePerSeatPaid;

  int get total => seats.length * pricePerSeatPaid;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': movie.name,
        'image': movie.image,
        'date': date.toIso8601String(),
        'time': time,
        'seats': seats,
        'price': pricePerSeatPaid,
      };

  factory Booking.fromJson(Map<String, dynamic> j) => Booking(
        id: j['id'] as String,
        movie: Movie(name: j['name'] as String, image: j['image'] as String),
        date: DateTime.parse(j['date'] as String),
        time: j['time'] as String,
        seats: (j['seats'] as List).cast<int>(),
        pricePerSeatPaid: j['price'] as int,
      );
}

/// Seat index 0..34 -> "A1".."E7".
String seatLabel(int index) => '${String.fromCharCode(65 + index ~/ seatsPerRow)}${index % seatsPerRow + 1}';

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
String formatDate(DateTime d) => '${_months[d.month - 1]} ${d.day}';
