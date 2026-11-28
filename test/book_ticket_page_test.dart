import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movies_booking/models/movie_model.dart';
import 'package:movies_booking/pages/book_ticket/book_ticket_page.dart';

void main() {
  for (final size in const [Size(320, 568), Size(360, 640), Size(412, 915)]) {
    testWidgets('booking page has no layout overflow at ${size.width.toInt()}x${size.height.toInt()}', (t) async {
      t.view.physicalSize = size;
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.resetPhysicalSize);
      await t.pumpWidget(MaterialApp(home: BookTicketPage(movie: movies.first)));
      await t.pump(const Duration(seconds: 3));
      expect(t.takeException(), isNull);
    });
  }

  testWidgets('Buy button is disabled until a seat is picked', (t) async {
    t.view.physicalSize = const Size(412, 915);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.resetPhysicalSize);
    await t.pumpWidget(MaterialApp(home: BookTicketPage(movie: movies.first)));
    await t.pump(const Duration(seconds: 3));
    expect(t.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed, isNull);
  });
}
