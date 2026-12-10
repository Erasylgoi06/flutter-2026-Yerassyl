import 'package:flutter_test/flutter_test.dart';
import 'package:profile_screen/data.dart';
import 'package:profile_screen/info_row.dart';
import 'package:profile_screen/main.dart';
import 'package:profile_screen/profile_header.dart';

void main() {
  testWidgets('Profile displays the student and four facts', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('My profile'), findsOneWidget);
    expect(find.text(myName), findsOneWidget);
    expect(find.text(myUniversity), findsOneWidget);
    expect(find.byType(ProfileHeader), findsOneWidget);
    expect(find.byType(InfoRow), findsNWidgets(4));
    expect(find.text('3'), findsOneWidget);
    expect(find.text('Thu 16:00–16:50'), findsOneWidget);
  });
}
