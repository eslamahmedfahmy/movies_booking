import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movies_booking/cubit/tickets_cubit.dart';
import 'package:movies_booking/data/tickets_repository.dart';
import 'package:movies_booking/main.dart';
import 'package:movies_booking/models/booking_model.dart';
import 'package:movies_booking/models/movie_model.dart';
import 'package:movies_booking/pages/book_ticket/book_ticket_page.dart';
import 'package:movies_booking/pages/movie/movie_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void phone(WidgetTester t, Size size) {
  SharedPreferences.setMockInitialValues({});
  t.view.physicalSize = size;
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.resetPhysicalSize);
}

Widget moviePage() => BlocProvider(
      create: (_) => TicketsCubit(TicketsRepository())..load(),
      child: MaterialApp(home: MoviePage(movie: movies.first)),
    );

final freeSeat = find.bySemanticsLabel(RegExp(r'Seat [A-E][1-7], free'));

Future<void> goToBooking(WidgetTester t) async {
  await t.pumpWidget(moviePage());
  await t.pump(const Duration(seconds: 3));
  await t.tap(find.text('Book ticket'));
  await settle(t, 5);
}

/// Steps time in small frames so route and tween animations really finish.
Future<void> settle(WidgetTester t, int seconds) async {
  for (var i = 0; i < seconds * 4; i++) {
    await t.pump(const Duration(milliseconds: 250));
  }
}

final buyButton = find.descendant(of: find.byType(BuyButton), matching: find.byType(ElevatedButton));

void main() {
  for (final size in const [Size(320, 568), Size(360, 640), Size(412, 915)]) {
    testWidgets('booking page: no overflow at ${size.width.toInt()}x${size.height.toInt()}', (t) async {
      phone(t, size);
      await t.pumpWidget(BlocProvider(
        create: (_) => TicketsCubit(TicketsRepository()),
        child: MaterialApp(home: BookTicketPage(movie: movies.first)),
      ));
      await t.pump(const Duration(seconds: 3));
      expect(t.takeException(), isNull);
    });
  }

  testWidgets('Buy is disabled until a seat is picked', (t) async {
    phone(t, const Size(412, 915));
    await goToBooking(t);
    expect(t.widget<ElevatedButton>(buyButton).onPressed, isNull);
    await t.tap(freeSeat.first);
    await t.pump();
    expect(t.widget<ElevatedButton>(buyButton).onPressed, isNotNull);
    expect(find.textContaining('Buy 1 ticket'), findsOneWidget);
    expect(find.text('\$8'), findsOneWidget);
  });

  testWidgets('back press on the booking page returns without error or ticket', (t) async {
    phone(t, const Size(412, 915));
    await goToBooking(t);
    expect(find.text('Screen'), findsOneWidget);
    await t.tap(find.byIcon(Icons.chevron_left));
    await settle(t, 3);
    expect(t.takeException(), isNull);
    expect(find.text('Book ticket'), findsOneWidget);
    expect(find.byType(BookTicketPage), findsNothing);
    final cubit = t.element(find.byType(MoviePage)).read<TicketsCubit>();
    expect(cubit.state, isEmpty);
  });

  testWidgets('full booking: ticket shows chosen day, time and seats and is saved', (t) async {
    phone(t, const Size(412, 915));
    await goToBooking(t);
    await t.tap(find.text('17:00'));
    await settle(t, 2);
    await t.tap(freeSeat.at(0));
    await t.tap(freeSeat.at(1));
    await t.pump();
    final today = DateTime.now();
    await t.tap(buyButton);
    await settle(t, 4);
    expect(find.textContaining('17:00'), findsWidgets);
    expect(find.textContaining('Seats '), findsOneWidget);
    expect(find.textContaining('\$16'), findsOneWidget);
    expect(find.text(movies.first.name), findsOneWidget);
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    expect(find.textContaining('${months[today.month - 1]} ${today.day}, 17:00'), findsOneWidget);
    expect(find.textContaining('May 15'), findsNothing);
    final cubit = t.element(find.byType(Scaffold).first).read<TicketsCubit>();
    expect(cubit.state.length, 1);
    expect(cubit.state.first.seats.length, 2);
    await t.pump(const Duration(seconds: 3));
  });

  testWidgets('tickets tab and profile tab show the saved ticket', (t) async {
    phone(t, const Size(412, 915));
    SharedPreferences.setMockInitialValues({});
    await t.pumpWidget(const MyApp());
    await t.pump(const Duration(seconds: 1));
    await t.tap(find.byTooltip('Tickets'));
    await t.pump();
    expect(find.textContaining('No tickets yet'), findsOneWidget);
    final cubit = t.element(find.byType(Scaffold).first).read<TicketsCubit>();
    await t.runAsync(() => cubit.add(_booking()));
    await t.pump();
    expect(find.textContaining('A2, A3'), findsOneWidget);
    await t.tap(find.byTooltip('Profile'));
    await t.pump();
    expect(find.text('1 ticket booked'), findsOneWidget);
    expect(find.text('\$16 spent'), findsOneWidget);
  });

  testWidgets('search finds a movie by part of its name', (t) async {
    phone(t, const Size(412, 915));
    await t.pumpWidget(const MyApp());
    await t.pump(const Duration(seconds: 1));
    await t.tap(find.byTooltip('Search movies'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(TextField), 'wick');
    await t.pumpAndSettle();
    expect(find.text('John Wick 4'), findsOneWidget);
    expect(find.text('Elvis'), findsNothing);
  });
}

Booking _booking() =>
    Booking(id: 'x', movie: movies.first, date: DateTime(2030, 1, 5), time: '20:00', seats: [1, 2]);
