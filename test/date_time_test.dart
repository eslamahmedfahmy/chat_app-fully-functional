import 'package:chat_app_fully_functional/utils/date_time.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<BuildContext> _ctx(WidgetTester tester) async {
  late BuildContext ctx;
  await tester.pumpWidget(MaterialApp(
    home: Builder(builder: (c) {
      ctx = c;
      return const SizedBox();
    }),
  ));
  return ctx;
}

void main() {
  testWidgets('getFormattedTime is empty for empty input', (tester) async {
    final ctx = await _ctx(tester);
    expect(MyDateUtil.getFormattedTime(context: ctx, time: ''), '');
  });

  testWidgets('last message time shows day and month for older messages',
      (tester) async {
    final ctx = await _ctx(tester);
    final old = DateTime(2020, 3, 5, 10).millisecondsSinceEpoch.toString();
    expect(MyDateUtil.getLastMessageTime(context: ctx, time: old), '5 Mar');
    expect(
      MyDateUtil.getLastMessageTime(context: ctx, time: old, showYear: true),
      '5 Mar 2020',
    );
  });

  testWidgets('last active handles missing and old values', (tester) async {
    final ctx = await _ctx(tester);
    expect(MyDateUtil.getLastActiveTime(context: ctx, lastActive: ''),
        'Last seen not available');
    final old = DateTime(2020, 3, 5, 10).millisecondsSinceEpoch.toString();
    expect(MyDateUtil.getLastActiveTime(context: ctx, lastActive: old),
        startsWith('Last seen on 5 Mar'));
  });

  testWidgets('last active does not say today for same day in another year',
      (tester) async {
    final ctx = await _ctx(tester);
    final now = DateTime.now();
    final lastYear = DateTime(now.year - 1, now.month, now.day, 9)
        .millisecondsSinceEpoch
        .toString();
    expect(MyDateUtil.getLastActiveTime(context: ctx, lastActive: lastYear),
        isNot(contains('today')));
  });
}
