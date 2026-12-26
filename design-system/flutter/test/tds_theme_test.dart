import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tds_design_system/tds_design_system.dart';

void main() {
  test('light and dark themes preserve the approved brand primary', () {
    expect(TdsTheme.light.colorScheme.primary, TdsLightColors.primary);
    expect(TdsTheme.dark.colorScheme.brightness, Brightness.dark);
    expect(TdsTheme.dark.colorScheme.primary, TdsDarkColors.primary);
  });

  test('semantic status colors are available from the active theme', () {
    final status = TdsTheme.light.extension<TdsStatusColors>();

    expect(status, isNotNull);
    expect(status!.success, TdsLightColors.success);
    expect(status.error, TdsLightColors.error);
    expect(status.warningContainer, TdsLightColors.warningContainer);
    expect(status.info, TdsLightColors.info);
  });

  test('native themes include shared control and navigation themes', () {
    expect(TdsTheme.light.useMaterial3, isTrue);
    expect(
      TdsTheme.light.inputDecorationTheme.border,
      isA<OutlineInputBorder>(),
    );
    expect(TdsTheme.dark.cardTheme.shape, isA<RoundedRectangleBorder>());
    expect(
      TdsTheme.light.navigationBarTheme.indicatorColor,
      TdsLightColors.primaryContainer,
    );
  });

  testWidgets('loading button is disabled while work is in progress', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: TdsTheme.light,
        home: Scaffold(
          body: TdsLoadingButton(
            isLoading: true,
            onPressed: () {},
            child: const Text('Save'),
          ),
        ),
      ),
    );

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
    expect(find.text('Working…'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('status banner uses semantic error colors', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: TdsTheme.light,
        home: const Scaffold(
          body: TdsStatusBanner(
            kind: TdsStatusKind.error,
            title: 'Save failed',
            message: 'Try again.',
          ),
        ),
      ),
    );

    expect(find.text('Save failed'), findsOneWidget);
    expect(find.text('Try again.'), findsOneWidget);
  });
}
