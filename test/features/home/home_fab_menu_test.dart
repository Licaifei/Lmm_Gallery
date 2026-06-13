import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lmm_gallery/features/home/presentation/widgets/home_fab_menu.dart';

void main() {
  group('HomeFabMenu', () {
    testWidgets('default state does not show expanded menu items', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_wrapWidget(
        isOpen: false,
      ));

      expect(find.text('上传照片'), findsNothing);
      expect(find.text('发布动态'), findsNothing);
      expect(find.text('原图保留'), findsNothing);
      expect(find.text('写下这一刻'), findsNothing);
      expect(find.byIcon(Icons.add), findsOneWidget);
      expect(find.byIcon(Icons.close), findsNothing);
    });

    testWidgets('tap FAB shows upload photo and create post', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_wrapWidget(
        isOpen: true,
      ));

      expect(find.text('上传照片'), findsOneWidget);
      expect(find.text('原图保留'), findsOneWidget);
      expect(find.text('发布动态'), findsOneWidget);
      expect(find.text('写下这一刻'), findsOneWidget);
      expect(find.byIcon(Icons.close), findsOneWidget);
      expect(find.byIcon(Icons.add), findsNothing);
    });

    testWidgets('tap close hides menu items', (WidgetTester tester) async {
      bool open = true;
      await tester.pumpWidget(_wrapWidget(
        isOpen: open,
        onToggle: () => open = false,
      ));

      expect(find.text('上传照片'), findsOneWidget);

      // Rebuild with isOpen = false to simulate close
      await tester.pumpWidget(_wrapWidget(
        isOpen: false,
      ));
      await tester.pumpAndSettle();

      expect(find.text('上传照片'), findsNothing);
      expect(find.text('发布动态'), findsNothing);
    });

    testWidgets('upload photo callback is triggered', (
      WidgetTester tester,
    ) async {
      bool called = false;
      await tester.pumpWidget(_wrapWidget(
        isOpen: true,
        onUploadPhoto: () => called = true,
      ));

      await tester.tap(find.text('上传照片'));
      await tester.pumpAndSettle();

      expect(called, isTrue);
    });

    testWidgets('create post callback is triggered', (
      WidgetTester tester,
    ) async {
      bool called = false;
      await tester.pumpWidget(_wrapWidget(
        isOpen: true,
        onCreatePost: () => called = true,
      ));

      await tester.tap(find.text('发布动态'));
      await tester.pumpAndSettle();

      expect(called, isTrue);
    });

    testWidgets('overlay tap triggers onToggle', (WidgetTester tester) async {
      bool toggled = false;
      await tester.pumpWidget(_wrapWidget(
        isOpen: true,
        onToggle: () => toggled = true,
      ));

      // Tap the overlay (first GestureDetector in the Stack, which is the dimmed background)
      final overlay = find.byType(GestureDetector).first;
      await tester.tap(overlay);
      await tester.pumpAndSettle();

      expect(toggled, isTrue);
    });

    testWidgets('FAB toggle switches between add and close icons', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_wrapWidget(isOpen: false));
      expect(find.byIcon(Icons.add), findsOneWidget);
      expect(find.byIcon(Icons.close), findsNothing);

      await tester.pumpWidget(_wrapWidget(isOpen: true));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.close), findsOneWidget);
      expect(find.byIcon(Icons.add), findsNothing);
    });
  });
}

Widget _wrapWidget({
  required bool isOpen,
  VoidCallback? onToggle,
  VoidCallback? onUploadPhoto,
  VoidCallback? onCreatePost,
}) {
  return MaterialApp(
    home: Scaffold(
      body: Stack(
        children: [
          const Center(child: Text('Feed content')),
          HomeFabMenu(
            isOpen: isOpen,
            onToggle: onToggle ?? () {},
            onUploadPhoto: onUploadPhoto ?? () {},
            onCreatePost: onCreatePost ?? () {},
          ),
        ],
      ),
    ),
  );
}
