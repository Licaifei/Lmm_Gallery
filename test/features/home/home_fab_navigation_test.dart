import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lmm_gallery/features/home/presentation/pages/home_page.dart';
import 'package:lmm_gallery/features/post/presentation/pages/create_post_page.dart';
import 'package:lmm_gallery/features/upload/presentation/pages/upload_original_page.dart';

void main() {
  testWidgets('FAB upload photo navigates to UploadOriginalPage', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.tap(find.text('上传照片').last);
    await tester.pumpAndSettle();

    expect(find.byType(UploadOriginalPage), findsOneWidget);
    expect(find.text('原图不会被压缩，缩略图仅用于浏览'), findsOneWidget);
  });

  testWidgets('UploadOriginalPage back button returns to home', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.tap(find.text('上传照片').last);
    await tester.pumpAndSettle();

    expect(find.byType(UploadOriginalPage), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.byType(UploadOriginalPage), findsNothing);
  });

  testWidgets('FAB create post navigates to CreatePostPage', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.tap(find.text('发布动态').last);
    await tester.pumpAndSettle();

    expect(find.byType(CreatePostPage), findsOneWidget);
    expect(find.text('记录这一刻...'), findsOneWidget);
    expect(find.text('添加照片'), findsOneWidget);
  });

  testWidgets('CreatePostPage close button returns to home', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.tap(find.text('发布动态').last);
    await tester.pumpAndSettle();

    expect(find.byType(CreatePostPage), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.byType(CreatePostPage), findsNothing);
  });
}
