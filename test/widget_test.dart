// Smoke tests: prove the app builds, renders, and that the language toggle
// and expand-all actually change what is on screen.
//
// Run with `flutter test`.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:chagres_updates/main.dart';
import 'package:chagres_updates/timeline_data.dart';

void main() {
  setUpAll(() {
    // Tests have no network; without this google_fonts throws when it tries
    // to fetch Playfair Display. Falls back to the default face instead.
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('renders the masthead in English', (WidgetTester tester) async {
    await tester.pumpWidget(const ChagresUpdatesApp());
    await tester.pump();

    expect(find.text('Activity Timeline'), findsOneWidget);
    expect(find.text('CHAGRES INITIATIVE'), findsOneWidget);
    expect(find.text('Expand all'), findsOneWidget);
  });

  testWidgets('the language toggle switches to Spanish', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ChagresUpdatesApp());
    await tester.pump();

    await tester.tap(find.text('Español'));
    await tester.pump();

    expect(find.text('Cronología de Actividades'), findsOneWidget);
    expect(find.text('Expandir todo'), findsOneWidget);
    expect(find.text('Activity Timeline'), findsNothing);
  });

  testWidgets('expand all flips the button to collapse', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ChagresUpdatesApp());
    await tester.pump();

    await tester.tap(find.text('Expand all'));
    await tester.pumpAndSettle();

    expect(find.text('Collapse all'), findsOneWidget);
    expect(find.text('Expand all'), findsNothing);
  });

  test('every entry has both languages filled in', () {
    for (final TimelineSeason season in kTimeline) {
      expect(season.title.en, isNotEmpty);
      expect(season.title.es, isNotEmpty);
      expect(season.summary.en, isNotEmpty);
      expect(season.summary.es, isNotEmpty);

      for (final TimelineEntry entry in season.entries) {
        expect(entry.date.en, isNotEmpty, reason: 'date.en on ${entry.title.en}');
        expect(entry.date.es, isNotEmpty, reason: 'date.es on ${entry.title.en}');
        expect(entry.title.en, isNotEmpty);
        expect(entry.title.es, isNotEmpty);
        expect(entry.institutions?.es ?? 'x', isNotEmpty);
        expect(entry.participants?.es ?? 'x', isNotEmpty);

        for (final Bi point in entry.points) {
          expect(point.en, isNotEmpty, reason: 'a bullet on ${entry.title.en}');
          expect(point.es, isNotEmpty, reason: 'a bullet on ${entry.title.en}');
        }
      }
    }
  });

  test('the timeline still holds all 27 entries', () {
    int total = 0;
    for (final TimelineSeason season in kTimeline) {
      total += season.entries.length;
    }
    expect(kTimeline.length, 2);
    expect(total, 27);
  });
}
