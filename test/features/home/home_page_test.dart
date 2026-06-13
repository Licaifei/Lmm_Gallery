import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lmm_gallery/features/home/presentation/pages/home_page.dart';

void main() {
  testWidgets('HomePage renders app name and sticker', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    expect(find.text('Lmm Gallery'), findsOneWidget);
    expect(find.text('仅家人可见'), findsOneWidget);
  });

  testWidgets('HomePage renders quick action buttons', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    expect(find.text('发布动态'), findsOneWidget);
    expect(find.text('上传照片'), findsOneWidget);
  });

  testWidgets('Bottom nav has all four tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    expect(find.text('首页'), findsOneWidget);
    expect(find.text('相册'), findsOneWidget);
    expect(find.text('大事记'), findsOneWidget);
    expect(find.text('我的'), findsOneWidget);
  });

  testWidgets('Feed first card contains required content', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    expect(find.text('奶奶'), findsOneWidget);
    expect(find.text('今天 10:28'), findsOneWidget);
    expect(find.text('第一次自己扶着站起来啦'), findsOneWidget);
    expect(find.text('喜欢 12'), findsOneWidget);
    expect(find.text('评论 3'), findsOneWidget);
  });

  testWidgets('Like button toggles count from 12 to 13', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    expect(find.text('喜欢 12'), findsOneWidget);

    // Scroll down so the like button is in the viewport
    await tester.scrollUntilVisible(find.text('喜欢 12'), 100);
    await tester.pumpAndSettle();

    await tester.tap(find.text('喜欢 12'));
    await tester.pumpAndSettle();

    expect(find.text('喜欢 13'), findsOneWidget);
    expect(find.text('喜欢 12'), findsNothing);

    // Toggle back
    await tester.tap(find.text('喜欢 13'));
    await tester.pumpAndSettle();

    expect(find.text('喜欢 12'), findsOneWidget);
    expect(find.text('喜欢 13'), findsNothing);
  });

  testWidgets('Quick action buttons do not overlap on narrow screen', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    final postButton = find.text('发布动态');
    final uploadButton = find.text('上传照片');

    expect(postButton, findsOneWidget);
    expect(uploadButton, findsOneWidget);

    final postRect = tester.getRect(postButton);
    final uploadRect = tester.getRect(uploadButton);

    // Buttons should not horizontally overlap
    expect(postRect.right, lessThanOrEqualTo(uploadRect.left));
  });

  testWidgets('Greeting banner shows correct text',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    expect(find.text('早上好，家人们！'), findsOneWidget);
    expect(find.text('记录宝宝成长的每一个美好瞬间'), findsOneWidget);
  });
}
