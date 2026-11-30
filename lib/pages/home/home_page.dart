import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:movies_booking/pages/home/widgets/all_movies.dart';
import 'package:movies_booking/pages/home/widgets/app_header.dart';
import 'package:movies_booking/pages/home/widgets/app_navigation.dart';
import 'package:movies_booking/pages/profile/profile_page.dart';
import 'package:movies_booking/pages/tickets/tickets_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Size size;
  double top = -300;
  double left = -300;
  int _tab = 0;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Container(color: Colors.black, width: size.width, height: size.height),
          if (_tab == 0) _moviesGrid(),
          if (_tab == 1) const TicketsPage(),
          if (_tab == 2) const ProfilePage(),
          if (_tab == 0) const AppHeader(),
          AppNavigation(index: _tab, onChanged: (i) => setState(() => _tab = i)),
        ],
      ),
    );
  }

  Widget _moviesGrid() {
    return Positioned.fill(
      child: GestureDetector(
        onPanUpdate: (details) {
          var topPos = top + (details.delta.dy * 1.5);
          var leftPos = left + (details.delta.dx * 1.5);
          setState(() {
            // Keep the grid in view: it is about 1280 wide and 2500 tall.
            top = topPos.clamp(math.min(size.height - 2500.0, 0.0), 0.0);
            left = leftPos.clamp(math.min(size.width - 1300.0, 0.0), 0.0);
          });
        },
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOut,
              top: top,
              left: left,
              child: const AllMovies(),
            ),
          ],
        ),
      ),
    );
  }
}
