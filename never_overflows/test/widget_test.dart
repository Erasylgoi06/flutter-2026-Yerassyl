import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:never_overflows/contact_card.dart';
import 'package:never_overflows/contacts.dart';
import 'package:never_overflows/main.dart';

void main() {
  test('Starter data has twenty contacts and the expected badge pattern', () {
    expect(contacts.length, 20);
    expect(contacts[0].unread, 0);
    expect(contacts[3].unread, 3);
    expect(contacts[4].unread, 0);
  });

  testWidgets('Long name does not overflow a narrow card', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: ContactCard(contact: contacts[4])),
      ),
    );
    expect(find.text(contacts[4].name), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Contacts list reaches the final entry', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('20 contacts'), findsOneWidget);
    await tester.scrollUntilVisible(find.text(contacts.last.name), 300);
    expect(find.text(contacts.last.name), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Unread count appears only for nonzero contacts', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              ContactCard(contact: contacts[0]),
              ContactCard(contact: contacts[1]),
            ],
          ),
        ),
      ),
    );
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
