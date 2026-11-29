import 'dart:convert';

import 'package:movies_booking/models/booking_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Keeps booked tickets on the device.
class TicketsRepository {
  static const _key = 'tickets';

  Future<List<Booking>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? const [];
    final out = <Booking>[];
    for (final item in raw) {
      try {
        out.add(Booking.fromJson(jsonDecode(item) as Map<String, dynamic>));
      } catch (_) {
        // Skip a damaged entry instead of losing every ticket.
      }
    }
    return out;
  }

  Future<void> save(List<Booking> tickets) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, tickets.map((b) => jsonEncode(b.toJson())).toList());
  }
}
