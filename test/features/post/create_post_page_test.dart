import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lmm_gallery/features/post/presentation/pages/create_post_page.dart';

void main() {
  testWidgets('publish button is disabled when editor is empty', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CreatePostPage()));

    await tester.tap(find.text('发布'));
    await tester.pump();

    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('typing content enables publish and shows local hint', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CreatePostPage()));

    await tester.enterText(find.byType(TextField), '今天第一次自己站起来了');
    await tester.tap(find.text('发布'));
    await tester.pump();

    expect(find.text('动态发布功能开发中'), findsOneWidget);
  });

  testWidgets('shows baby and album chips', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CreatePostPage()));

    expect(find.text('小满'), findsOneWidget);
    expect(find.text('成长日常'), findsOneWidget);
  });

  testWidgets('shows photo strip and add photo action', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CreatePostPage()));

    expect(find.text('添加照片'), findsOneWidget);
    expect(find.text('候选照片 1'), findsOneWidget);
    expect(find.text('候选照片 2'), findsOneWidget);
    expect(find.text('候选照片 3'), findsOneWidget);
  });

  testWidgets('adding mock photos enables publish', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: CreatePostPage()));

    await tester.tap(find.text('添加照片'));
    await tester.pump();
    await tester.tap(find.text('发布'));
    await tester.pump();

    expect(find.text('动态发布功能开发中'), findsOneWidget);
  });
}
