import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_booking/cubit/tickets_cubit.dart';
import 'package:movies_booking/data/tickets_repository.dart';
import 'package:movies_booking/pages/home/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.repository});

  /// Tests pass their own repository.
  final TicketsRepository? repository;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TicketsCubit(repository ?? TicketsRepository())..load(),
      child: MaterialApp(
        title: 'Movies Booking',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellow, brightness: Brightness.dark),
          useMaterial3: true,
        ),
        home: const HomePage(),
      ),
    );
  }
}
