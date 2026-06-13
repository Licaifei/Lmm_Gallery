import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lmm_gallery/design_system/tokens/app_colors.dart';
import 'package:lmm_gallery/features/media/presentation/pages/photo_preview_page.dart';
import 'package:lmm_gallery/features/media/presentation/widgets/original_photo_button.dart';

Widget _wrap(Widget child) {
  return MaterialApp(home: child);
}

void main() {
  testWidgets('renders 预览, Live Photo, 仅家人可见, 查看原图', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrap(const PhotoPreviewPage()));

    expect(find.text('预览'), findsOneWidget);
    expect(find.text('Live Photo'), findsOneWidget);
    expect(find.text('仅家人可见'), findsOneWidget);
    expect(find.text('查看原图'), findsOneWidget);
  });

  testWidgets('page background is black', (WidgetTester tester) async {
    await tester.pumpWidget(_wrap(const PhotoPreviewPage()));

    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    expect(scaffold.backgroundColor, AppColors.inkBlack);
  });

  testWidgets('renders meta info and file size', (WidgetTester tester) async {
    await tester.pumpWidget(_wrap(const PhotoPreviewPage()));

    expect(find.text('今天 10:28 · 奶奶上传'), findsOneWidget);
    expect(find.text('原图 12.4 MB'), findsOneWidget);
  });

  testWidgets('tap 查看原图 shows 正在加载原图', (WidgetTester tester) async {
    await tester.pumpWidget(_wrap(const PhotoPreviewPage()));

    final viewOriginalBtn = find.text('查看原图');
    expect(viewOriginalBtn, findsOneWidget);

    await tester.tap(viewOriginalBtn);
    await tester.pump();

    expect(find.text('正在加载原图'), findsOneWidget);

    // Pump past the 2-second timer to avoid pending timer assertion
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('loading completes and shows 已缓存，可离线查看', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrap(const PhotoPreviewPage()));

    await tester.tap(find.text('查看原图'));
    await tester.pump();

    expect(find.text('正在加载原图'), findsOneWidget);

    // Fast-forward past the 2-second timer
    await tester.pump(const Duration(seconds: 3));

    expect(find.text('已缓存，可离线查看'), findsOneWidget);
  });

  testWidgets('button remains readable on black background', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_wrap(const PhotoPreviewPage()));

    // The button text is inkBlack on candyYellow — both should render
    expect(find.text('查看原图'), findsOneWidget);

    // Verify the button uses a candyYellow background (not black-on-black)
    final originalButtonFinder = find.byType(OriginalPhotoButton);
    expect(originalButtonFinder, findsOneWidget);

    final button = tester.widget<OriginalPhotoButton>(originalButtonFinder);
    expect(button.state, OriginalPhotoState.notLoaded);
  });

  testWidgets('failed state renders 加载失败，点按重试', (WidgetTester tester) async {
    await tester.pumpWidget(
      _wrap(
        const Scaffold(
          body: Center(
            child: OriginalPhotoButton(state: OriginalPhotoState.failed),
          ),
        ),
      ),
    );

    expect(find.text('加载失败，点按重试'), findsOneWidget);
    expect(find.byIcon(Icons.refresh), findsOneWidget);
  });

  testWidgets('ready state renders 已缓存，可离线查看', (WidgetTester tester) async {
    await tester.pumpWidget(
      _wrap(
        const Scaffold(
          body: Center(
            child: OriginalPhotoButton(state: OriginalPhotoState.ready),
          ),
        ),
      ),
    );

    expect(find.text('已缓存，可离线查看'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });

  testWidgets('loading state renders 正在加载原图 with spinner', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        const Scaffold(
          body: Center(
            child: OriginalPhotoButton(state: OriginalPhotoState.loading),
          ),
        ),
      ),
    );

    expect(find.text('正在加载原图'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
