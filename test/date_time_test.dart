import 'package:chat_app_fully_functional/utils/date_time.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

String ms(DateTime d) => d.millisecondsSinceEpoch.toString();

Future<void> withContext(
  WidgetTester tester,
  void Function(BuildContext context) body,
) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) {
          body(context);
          return const SizedBox();
        },
      ),
    ),
  );
}

void main() {
  testWidgets('last message time shows the clock for today', (tester) async {
    await withContext(tester, (context) {
      final now = DateTime.now();
      final text = MyDateUtil.getLastMessageTime(
        context: context,
        time: ms(now),
      );
      expect(text, TimeOfDay.fromDateTime(now).format(context));
    });
  });

  testWidgets('last message time shows day and month for older days',
      (tester) async {
    await withContext(tester, (context) {
      final text = MyDateUtil.getLastMessageTime(
        context: context,
        time: ms(DateTime(2020, 3, 5, 10)),
      );
      expect(text, '5 Mar');
      final withYear = MyDateUtil.getLastMessageTime(
        context: context,
        time: ms(DateTime(2020, 3, 5, 10)),
        showYear: true,
      );
      expect(withYear, '5 Mar 2020');
    });
  });

  testWidgets('empty time gives an empty string', (tester) async {
    await withContext(tester, (context) {
      expect(MyDateUtil.getFormattedTime(context: context, time: ''), '');
    });
  });

  testWidgets('last active handles missing values and other years',
      (tester) async {
    await withContext(tester, (context) {
      expect(
        MyDateUtil.getLastActiveTime(context: context, lastActive: ''),
        'Last seen not available',
      );
      final now = DateTime.now();
      final sameDayLastYear = DateTime(now.year - 1, now.month, now.day, 9);
      final text = MyDateUtil.getLastActiveTime(
        context: context,
        lastActive: ms(sameDayLastYear),
      );
      expect(text.startsWith('Last seen today'), isFalse);
    });
  });

  testWidgets('every month gets its short English name', (tester) async {
    await withContext(tester, (context) {
      const names = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      for (var m = 1; m <= 12; m++) {
        final text = MyDateUtil.getLastMessageTime(
          context: context,
          time: ms(DateTime(2020, m, 5, 12)),
        );
        expect(text, '5 ${names[m - 1]}');
      }
    });
  });
}
