import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_booking/cubit/tickets_cubit.dart';
import 'package:movies_booking/models/booking_model.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<TicketsCubit, List<Booking>>(
        builder: (context, tickets) {
          final spent = tickets.fold<int>(0, (sum, b) => sum + b.total);
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.person, size: 72, color: Colors.white70),
                const SizedBox(height: 16),
                Text('${tickets.length} ${tickets.length == 1 ? 'ticket' : 'tickets'} booked', style: const TextStyle(color: Colors.white, fontSize: 22)),
                const SizedBox(height: 6),
                Text('\$$spent spent', style: const TextStyle(color: Colors.white70, fontSize: 16)),
                const SizedBox(height: 24),
                OutlinedButton(
                  onPressed: tickets.isEmpty ? null : () => context.read<TicketsCubit>().clear(),
                  child: const Text('Clear my tickets'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
