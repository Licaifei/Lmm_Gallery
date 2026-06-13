import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lmm_gallery/features/upload/presentation/pages/upload_original_page.dart';

void main() {
  testWidgets('shows upload title and add original button', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: UploadOriginalPage()));

    expect(find.text('上传照片'), findsOneWidget);
    expect(find.text('添加原图'), findsOneWidget);
  });

  testWidgets('shows original, EXIF, and Live Photo guidance', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: UploadOriginalPage()));

    expect(find.textContaining('原图保留'), findsOneWidget);
    expect(find.textContaining('EXIF'), findsOneWidget);
    expect(find.textContaining('Live Photo'), findsWidgets);
    expect(find.text('原图不会被压缩，缩略图仅用于浏览'), findsOneWidget);
  });

  testWidgets('shows ready, live photo, and failed queue states', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: UploadOriginalPage()));

    expect(find.text('已就绪'), findsOneWidget);
    expect(find.text('Live Photo 已配对'), findsOneWidget);
    expect(find.text('上传失败'), findsOneWidget);
  });

  testWidgets('failed item shows retry action', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: UploadOriginalPage()));

    expect(find.text('重试'), findsOneWidget);
  });
}
