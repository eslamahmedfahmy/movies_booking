import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import 'package:movies_booking/models/booking_model.dart';
import 'package:movies_booking/widgets/poster_image.dart';
import 'package:movies_booking/widgets/dotted_line.dart';
import 'package:movies_booking/widgets/glass_icon_button.dart';
import 'package:movies_booking/widgets/scaleup_animation.dart';
import 'package:movies_booking/widgets/translate_animation.dart';

class TicketPage extends StatelessWidget {
  const TicketPage({super.key, required this.booking});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PosterImage(booking.movie.image, width: double.infinity, height: double.infinity, cacheWidth: 1000),
          Positioned(
            top: 170,
            left: 40,
            right: 40,
            bottom: 120,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: TranslateRightAnimation(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        offset: Offset(0, 2),
                        blurRadius: 10,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(40),
                    child: Stack(
                      children: [
                        PosterImage(booking.movie.image, width: double.infinity, height: double.infinity, cacheWidth: 1000),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: ClipRect(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                              child: Column(
                                children: [
                                  const DottedLine(),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      children: [
                                        const SizedBox(height: 20),
                                        Text(
                                          booking.movie.name,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 28,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Text(
                                          '${formatDate(booking.date)}, ${booking.time}',
                                          style: const TextStyle(
                                            fontSize: 18,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          'Seats ${booking.seats.map(seatLabel).join(', ')}  |  \$${booking.total}',
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Image.asset(
                                          'assets/qr.png',
                                          height: 100,
                                          color: Colors.white,
                                        ),
                                        const SizedBox(height: 20),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: ScaleUpAnimation(
                child: GlassIconButton(
                  onTap: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.chevron_left_outlined,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
