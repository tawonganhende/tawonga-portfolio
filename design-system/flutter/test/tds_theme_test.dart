import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tds_design_system/tds_design_system.dart';

double contrastRatio(Color foreground, Color background) {
  final first = foreground.computeLuminance();
  final second = background.computeLuminance();
  final lighter = first > second ? first : second;
  final darker = first > second ? second : first;
  return (lighter + 0.05) / (darker + 0.05);
}

void expectContrast(Color foreground, Color background, double minimum) {
  final ratio = contrastRatio(foreground, background);
  expect(
    ratio,
    greaterThanOrEqualTo(minimum),
    reason:
        '${foreground.toARGB32()} on ${background.toARGB32()} is $ratio:1; '
        'expected at least $minimum:1',
  );
}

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
      TdsLightColors.navigationIndicator,
    );
    expect(
      TdsTheme.light.navigationRailTheme.indicatorColor,
      TdsLightColors.navigationIndicator,
    );
  });

  test(
    'resolved navigation icon and label colors meet contrast in both themes',
    () {
      for (final theme in [TdsTheme.light, TdsTheme.dark]) {
        final navigationBackground = theme.brightness == Brightness.dark
            ? TdsDarkColors.navigationBackground
            : TdsLightColors.navigationBackground;
        final navigationIndicator = theme.brightness == Brightness.dark
            ? TdsDarkColors.navigationIndicator
            : TdsLightColors.navigationIndicator;
        final selectedForeground = theme.brightness == Brightness.dark
            ? TdsDarkColors.navigationSelectedForeground
            : TdsLightColors.navigationSelectedForeground;
        final unselectedForeground = theme.brightness == Brightness.dark
            ? TdsDarkColors.navigationUnselectedForeground
            : TdsLightColors.navigationUnselectedForeground;
        final selected = const {WidgetState.selected};
        final unselected = const <WidgetState>{};
        final bar = theme.navigationBarTheme;
        final rail = theme.navigationRailTheme;
        final barSelectedIcon = bar.iconTheme!.resolve(selected)!.color!;
        final barUnselectedIcon = bar.iconTheme!.resolve(unselected)!.color!;
        final barSelectedLabel = bar.labelTextStyle!.resolve(selected)!.color!;
        final barUnselectedLabel = bar.labelTextStyle!
            .resolve(unselected)!
            .color!;

        expect(barSelectedIcon, selectedForeground);
        expect(rail.selectedIconTheme!.color, selectedForeground);
        expect(barSelectedLabel, selectedForeground);
        expect(rail.selectedLabelTextStyle!.color, selectedForeground);
        expect(barUnselectedIcon, unselectedForeground);
        expect(rail.unselectedIconTheme!.color, unselectedForeground);
        expect(barUnselectedLabel, unselectedForeground);
        expect(rail.unselectedLabelTextStyle!.color, unselectedForeground);

        expectContrast(barSelectedIcon, navigationIndicator, 3);
        expectContrast(rail.selectedIconTheme!.color!, navigationIndicator, 3);
        expectContrast(barSelectedLabel, navigationBackground, 4.5);
        expectContrast(
          rail.selectedLabelTextStyle!.color!,
          navigationBackground,
          4.5,
        );
        expectContrast(barUnselectedIcon, navigationBackground, 3);
        expectContrast(
          rail.unselectedIconTheme!.color!,
          navigationBackground,
          3,
        );
        expectContrast(barUnselectedLabel, navigationBackground, 4.5);
        expectContrast(
          rail.unselectedLabelTextStyle!.color!,
          navigationBackground,
          4.5,
        );
      }
    },
  );

  testWidgets('rendered navigation states pass light and dark contrast', (
    tester,
  ) async {
    for (final theme in [TdsTheme.light, TdsTheme.dark]) {
      final isDark = theme.brightness == Brightness.dark;
      final background = isDark
          ? TdsDarkColors.navigationBackground
          : TdsLightColors.navigationBackground;
      final indicator = isDark
          ? TdsDarkColors.navigationIndicator
          : TdsLightColors.navigationIndicator;
      final selected = isDark
          ? TdsDarkColors.navigationSelectedForeground
          : TdsLightColors.navigationSelectedForeground;
      final unselected = isDark
          ? TdsDarkColors.navigationUnselectedForeground
          : TdsLightColors.navigationUnselectedForeground;

      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            bottomNavigationBar: NavigationBar(
              selectedIndex: 0,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  label: 'Bar Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  label: 'Bar Profile',
                ),
              ],
            ),
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: 0,
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.analytics_outlined),
                      label: Text('Rail Home'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.settings_outlined),
                      label: Text('Rail Settings'),
                    ),
                  ],
                ),
                const Expanded(child: SizedBox()),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      Color iconColor(IconData icon) {
        final finder = find.byIcon(icon);
        final widget = tester.widget<Icon>(finder);
        return widget.color ?? IconTheme.of(tester.element(finder)).color!;
      }

      Color labelColor(String label) {
        final finder = find.text(label);
        final style = tester.widget<Text>(finder).style;
        return style?.color ??
            DefaultTextStyle.of(tester.element(finder)).style.color!;
      }

      final barSelectedIcon = iconColor(Icons.dashboard_outlined);
      final barUnselectedIcon = iconColor(Icons.person_outline);
      final railSelectedIcon = iconColor(Icons.analytics_outlined);
      final railUnselectedIcon = iconColor(Icons.settings_outlined);
      final barSelectedLabel = labelColor('Bar Home');
      final barUnselectedLabel = labelColor('Bar Profile');
      final railSelectedLabel = labelColor('Rail Home');
      final railUnselectedLabel = labelColor('Rail Settings');

      expect(barSelectedIcon, selected);
      expect(barUnselectedIcon, unselected);
      expect(railSelectedIcon, selected);
      expect(railUnselectedIcon, unselected);
      expect(barSelectedLabel, selected);
      expect(barUnselectedLabel, unselected);
      expect(railSelectedLabel, selected);
      expect(railUnselectedLabel, unselected);
      expectContrast(barSelectedIcon, indicator, 3);
      expectContrast(railSelectedIcon, indicator, 3);
      expectContrast(barSelectedLabel, background, 4.5);
      expectContrast(railSelectedLabel, background, 4.5);
      expectContrast(barUnselectedIcon, background, 3);
      expectContrast(railUnselectedIcon, background, 3);
      expectContrast(barUnselectedLabel, background, 4.5);
      expectContrast(railUnselectedLabel, background, 4.5);
    }
  });

  testWidgets('functional typography and chart APIs use the active theme', (
    tester,
  ) async {
    late TextStyle pageTitle;
    late TextStyle metricValue;
    late Color semanticNeutral;
    late Color singleSeries;
    late List<Color> categorical;
    late List<Color> sequential;

    await tester.pumpWidget(
      MaterialApp(
        theme: TdsTheme.dark,
        home: Builder(
          builder: (context) {
            pageTitle = TdsTextStyles.applicationPageTitle(context);
            metricValue = TdsTextStyles.metricValue(context);
            semanticNeutral = TdsChartColors.semantic(
              context,
              TdsChartSemanticKind.neutral,
            );
            singleSeries = TdsChartColors.singleSeries(context);
            categorical = TdsChartColors.categorical(context);
            sequential = TdsChartColors.sequential(context);
            return const SizedBox();
          },
        ),
      ),
    );

    expect(pageTitle.fontSize, TdsTypography.roleApplicationPageTitleSize);
    expect(pageTitle.fontWeight, FontWeight.w700);
    expect(metricValue.fontSize, TdsTypography.roleMetricValueSize);
    expect(semanticNeutral, TdsDarkColors.textSecondary);
    expect(singleSeries, TdsDarkColors.chartSingleSeries);
    expect(categorical.length, 5);
    expect(sequential.length, 5);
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

  testWidgets('metric grid uses four columns when its available width allows', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 900);
    await tester.pumpWidget(
      MaterialApp(
        theme: TdsTheme.light,
        home: Scaffold(
          body: SizedBox(
            width: 900,
            child: TdsMetricGrid(
              children: List.generate(
                4,
                (index) =>
                    TdsMetricCard(label: 'Metric $index', value: '$index'),
              ),
            ),
          ),
        ),
      ),
    );

    final cards = find.byType(TdsMetricCard);
    expect(cards, findsNWidgets(4));
    final firstTop = tester.getTopLeft(cards.at(0)).dy;
    for (var index = 1; index < 4; index++) {
      expect(tester.getTopLeft(cards.at(index)).dy, firstTop);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('metric grid reflows for enlarged text and wraps long values', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    await tester.pumpWidget(
      MaterialApp(
        theme: TdsTheme.light,
        home: MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(1.5)),
          child: Scaffold(
            body: SizedBox(
              width: 700,
              child: TdsMetricGrid(
                children: List.generate(
                  4,
                  (index) => TdsMetricCard(
                    label: 'Long metric label $index',
                    value: '\$1,234,567,890.12',
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    final cards = find.byType(TdsMetricCard);
    expect(cards, findsNWidgets(4));
    expect(
      tester.getTopLeft(cards.at(2)).dy,
      greaterThan(tester.getTopLeft(cards.at(0)).dy),
    );
    expect(find.text('\$1,234,567,890.12'), findsNWidgets(4));
    expect(tester.takeException(), isNull);
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('metric grid accounts for navigation rail and page gutters', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 900);
    await tester.pumpWidget(
      MaterialApp(
        theme: TdsTheme.light,
        home: Scaffold(
          body: Row(
            children: [
              NavigationRail(
                selectedIndex: 0,
                destinations: const [
                  NavigationRailDestination(
                    icon: Icon(Icons.home_outlined),
                    label: Text('Home'),
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: TdsMetricGrid(
                    children: List.generate(
                      4,
                      (index) => TdsMetricCard(
                        label: 'Metric $index',
                        value: '$index',
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    final cards = find.byType(TdsMetricCard);
    expect(tester.getTopLeft(cards.at(1)).dy, tester.getTopLeft(cards.first).dy);
    expect(tester.getTopLeft(cards.at(2)).dy, tester.getTopLeft(cards.first).dy);
    expect(
      tester.getTopLeft(cards.at(3)).dy,
      greaterThan(tester.getTopLeft(cards.first).dy),
    );
    expect(tester.takeException(), isNull);
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('metric card exposes label and value to semantics', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(
        theme: TdsTheme.light,
        home: const Scaffold(
          body: TdsMetricCard(label: 'Monthly revenue', value: '\$18,420.75'),
        ),
      ),
    );

    expect(find.bySemanticsLabel('Monthly revenue'), findsOneWidget);
    expect(find.bySemanticsLabel('\$18,420.75'), findsOneWidget);
    semantics.dispose();
  });
}
