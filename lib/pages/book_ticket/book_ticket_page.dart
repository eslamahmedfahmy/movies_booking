import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_booking/cubit/movies_cubit.dart';
import 'package:movies_booking/cubit/tickets_cubit.dart';
import 'package:movies_booking/models/booking_model.dart';
import 'package:movies_booking/models/movie_model.dart';
import 'package:movies_booking/pages/book_ticket/widgets/day_selector.dart';
import 'package:movies_booking/pages/book_ticket/widgets/screen.dart';
import 'package:movies_booking/pages/book_ticket/widgets/seat_selector.dart';
import 'package:movies_booking/pages/book_ticket/widgets/time_selector.dart';
import 'package:movies_booking/widgets/glass_icon_button.dart';
import 'package:movies_booking/widgets/scaleup_animation.dart';

class BookTicketPage extends StatelessWidget {
  const BookTicketPage({super.key, required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final tickets = context.read<TicketsCubit>();
        return MoviesCubit(
          takenSeats: (date, time) => {
            for (final b in tickets.state)
              if (b.movie.name == movie.name && b.date == date && b.time == time) ...b.seats
          },
        )..loadSeats();
      },
      child: BookTicketView(movie: movie),
    );
  }
}

class BookTicketView extends StatelessWidget {
  const BookTicketView({super.key, required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return BlocListener<MoviesCubit, MoviesState>(
      listener: (context, state) {
        if (state.status.isBooked) {
          Navigator.pop(
            context,
            Booking(
              id: DateTime.now().microsecondsSinceEpoch.toString(),
              movie: movie,
              date: state.date,
              time: state.time,
              seats: List.of(state.selected)..sort(),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
            children: [
              _getHeader(context),
              DateDaySelector(
                onChanged: (value) => context.read<MoviesCubit>().loadSeats(date: value),
              ),
              const SizedBox(height: 12),
              const TimeSelector(),
              const SizedBox(height: 20),
              const Screen(),
              const SeatSelector(),
            ],
          ),
          ),
        ),
        bottomNavigationBar: const BuyButton(),
      ),
    );
  }

  Padding _getHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          GlassIconButton(
            onTap: () => Navigator.pop(context),
            icon: const Icon(
              Icons.chevron_left,
              color: Colors.white,
            ),
          ),
          Expanded(
            child: RichText(
              textAlign: TextAlign.end,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: movie.name,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
                  ),

                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class BuyButton extends StatelessWidget {
  const BuyButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ScaleUpAnimation(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocBuilder<MoviesCubit, MoviesState>(
            builder: (context, state) {
              return ElevatedButton(
                // Nothing to buy until at least one seat is selected.
                onPressed: state.totalSelected == 0 ? null : () => context.read<MoviesCubit>().book(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  disabledBackgroundColor: Colors.white24,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Buy ${state.totalSelected > 0 ? '${state.totalSelected} ${state.totalSelected == 1 ? 'ticket' : 'tickets'}' : ''}',
                      style: const TextStyle(color: Colors.black, fontSize: 18),
                    ),
                    Text(
                      '\$${state.totalPrice}',
                      style: const TextStyle(color: Colors.black, fontSize: 18),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
