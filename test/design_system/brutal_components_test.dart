import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lmm_gallery/design_system/components/brutal_button.dart';
import 'package:lmm_gallery/design_system/components/brutal_card.dart';
import 'package:lmm_gallery/design_system/components/sticker_badge.dart';
import 'package:lmm_gallery/design_system/tokens/app_colors.dart';
import 'package:lmm_gallery/design_system/tokens/app_borders.dart';
import 'package:lmm_gallery/design_system/tokens/app_shadows.dart';

void main() {
  testWidgets('BrutalCard renders with black border and hard shadow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BrutalCard(
            backgroundColor: AppColors.paperWhite,
            child: const Text('Card Content'),
          ),
        ),
      ),
    );

    expect(find.text('Card Content'), findsOneWidget);
    final container = tester.widget<Container>(find.byType(Container));
    final decoration = container.decoration as BoxDecoration;
    expect(decoration.border, isNotNull);
    expect(decoration.boxShadow, AppShadows.brutal);
  });

  testWidgets('BrutalButton renders candy color with icon and label', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BrutalButton(
            label: 'Click Me',
            icon: const Icon(Icons.star),
            color: AppColors.candyPink,
          ),
        ),
      ),
    );

    expect(find.text('Click Me'), findsOneWidget);
    expect(find.byIcon(Icons.star), findsOneWidget);

    final container = tester.widget<Container>(
      find
          .ancestor(of: find.text('Click Me'), matching: find.byType(Container))
          .first,
    );
    final decoration = container.decoration as BoxDecoration;
    expect(decoration.color, AppColors.candyPink);
    expect(decoration.border, isNotNull);
  });

  testWidgets('BrutalButton has minimum 44x44 hit area', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BrutalButton(label: 'Go'),
        ),
      ),
    );

    final constraintsFinder = find.byType(AnimatedContainer);
    final widget = tester.widget<AnimatedContainer>(constraintsFinder);
    final constraints = widget.constraints;
    expect(constraints?.minWidth, greaterThanOrEqualTo(44));
    expect(constraints?.minHeight, greaterThanOrEqualTo(44));
  });

  testWidgets('BrutalButton shows pressed state on tap', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BrutalButton(label: 'Press'),
        ),
      ),
    );

    final gestureDetector = find.byType(GestureDetector);
    await tester.press(gestureDetector);
    await tester.pump();

    final container = tester.widget<AnimatedContainer>(
      find.descendant(
          of: gestureDetector, matching: find.byType(AnimatedContainer)),
    );
    // When pressed, shadow should be null
    final decoration = container.decoration as BoxDecoration;
    expect(decoration.boxShadow, isNull);
  });

  testWidgets('StickerBadge renders with rotation and label', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: StickerBadge(
            label: '仅家人可见',
            backgroundColor: AppColors.candyGreen,
            icon: Icons.lock,
          ),
        ),
      ),
    );

    expect(find.text('仅家人可见'), findsOneWidget);
    expect(find.byIcon(Icons.lock), findsOneWidget);
  });

  test('AppColors has Neo-Brutalism tokens', () {
    expect(AppColors.paperWhite, const Color(0xFFFFF8E8));
    expect(AppColors.inkBlack, const Color(0xFF111111));
    expect(AppColors.candyGreen, const Color(0xFF8CFF9A));
    expect(AppColors.candyYellow, const Color(0xFFFFE66D));
    expect(AppColors.candyPink, const Color(0xFFFF7AB6));
    expect(AppColors.candyBlue, const Color(0xFF65B8FF));
  });

  test('AppBorders provides brutal border styles', () {
    expect(AppBorders.brutalBlack.color, AppColors.inkBlack);
    expect(AppBorders.brutalBlack.width, 3.0);
  });

  test('AppShadows provides brutal shadow styles', () {
    expect(AppShadows.brutal.length, 1);
    expect(AppShadows.brutal.first.color, AppColors.inkBlack);
    expect(AppShadows.brutal.first.offset, const Offset(4, 4));
    expect(AppShadows.brutal.first.blurRadius, 0);
    expect(AppShadows.brutalDeep.first.offset, const Offset(5, 5));
  });
}
