import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_booking/cubit/tickets_cubit.dart';
import 'package:movies_booking/models/booking_model.dart';
import 'package:movies_booking/pages/ticket/ticket_page.dart';

class TicketsPage extends StatelessWidget {
  const TicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<TicketsCubit, List<Booking>>(
        builder: (context, tickets) {
          if (tickets.isEmpty) {
            return const Center(
              child: Text(
                'No tickets yet.\nPick a movie and book your seats.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 18),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 90, 20, 120),
            itemCount: tickets.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              final b = tickets[i];
              return ListTile(
                key: ValueKey(b.id),
                tileColor: Colors.white12,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                title: Text(b.movie.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                subtitle: Text(
                  '${formatDate(b.date)}, ${b.time}  |  ${b.seats.map(seatLabel).join(', ')}  |  \$${b.total}',
                  style: const TextStyle(color: Colors.white70),
                ),
                trailing: const Icon(Icons.chevron_right, color: Colors.white70),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(builder: (_) => TicketPage(booking: b)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
