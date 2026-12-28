import 'package:flutter/material.dart';

import 'tds_tokens.g.dart';

@immutable
class TdsStatusColors extends ThemeExtension<TdsStatusColors> {
  const TdsStatusColors({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.error,
    required this.onError,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.info,
    required this.onInfo,
    required this.infoContainer,
    required this.onInfoContainer,
  });

  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color error;
  final Color onError;
  final Color errorContainer;
  final Color onErrorContainer;
  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color onWarningContainer;
  final Color info;
  final Color onInfo;
  final Color infoContainer;
  final Color onInfoContainer;

  @override
  TdsStatusColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? error,
    Color? onError,
    Color? errorContainer,
    Color? onErrorContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? onWarningContainer,
    Color? info,
    Color? onInfo,
    Color? infoContainer,
    Color? onInfoContainer,
  }) {
    return TdsStatusColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      errorContainer: errorContainer ?? this.errorContainer,
      onErrorContainer: onErrorContainer ?? this.onErrorContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      infoContainer: infoContainer ?? this.infoContainer,
      onInfoContainer: onInfoContainer ?? this.onInfoContainer,
    );
  }

  @override
  TdsStatusColors lerp(
    covariant ThemeExtension<TdsStatusColors>? other,
    double t,
  ) {
    if (other is! TdsStatusColors) return this;
    return TdsStatusColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      errorContainer: Color.lerp(errorContainer, other.errorContainer, t)!,
      onErrorContainer: Color.lerp(
        onErrorContainer,
        other.onErrorContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      onWarningContainer: Color.lerp(
        onWarningContainer,
        other.onWarningContainer,
        t,
      )!,
      info: Color.lerp(info, other.info, t)!,
      onInfo: Color.lerp(onInfo, other.onInfo, t)!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
      onInfoContainer: Color.lerp(onInfoContainer, other.onInfoContainer, t)!,
    );
  }
}

abstract final class TdsTextStyles {
  static TextStyle applicationPageTitle(BuildContext context) => _style(
    context,
    TdsTypography.roleApplicationPageTitleSize,
    TdsTypography.roleApplicationPageTitleWeight,
    TdsTypography.roleApplicationPageTitleLineHeight,
  );

  static TextStyle applicationSectionTitle(BuildContext context) => _style(
    context,
    TdsTypography.roleApplicationSectionTitleSize,
    TdsTypography.roleApplicationSectionTitleWeight,
    TdsTypography.roleApplicationSectionTitleLineHeight,
  );

  static TextStyle applicationCardTitle(BuildContext context) => _style(
    context,
    TdsTypography.roleApplicationCardTitleSize,
    TdsTypography.roleApplicationCardTitleWeight,
    TdsTypography.roleApplicationCardTitleLineHeight,
  );

  static TextStyle metricValue(BuildContext context) => _style(
    context,
    TdsTypography.roleMetricValueSize,
    TdsTypography.roleMetricValueWeight,
    TdsTypography.roleMetricValueLineHeight,
  );

  static TextStyle metricLabel(BuildContext context) => _style(
    context,
    TdsTypography.roleMetricLabelSize,
    TdsTypography.roleMetricLabelWeight,
    TdsTypography.roleMetricLabelLineHeight,
  );

  static TextStyle _style(
    BuildContext context,
    double size,
    int weight,
    double lineHeight,
  ) {
    final fontWeight = switch (weight) {
      700 => FontWeight.w700,
      500 => FontWeight.w500,
      _ => FontWeight.w400,
    };
    return TextStyle(
      color: Theme.of(context).colorScheme.onSurface,
      fontSize: size,
      fontWeight: fontWeight,
      height: lineHeight,
    );
  }
}

enum TdsChartSemanticKind { neutral, success, warning, error, info }

abstract final class TdsChartColors {
  static Color singleSeries(BuildContext context) =>
      _isDark(context)
          ? TdsDarkColors.chartSingleSeries
          : TdsLightColors.chartSingleSeries;

  static List<Color> categorical(BuildContext context) => _isDark(context)
      ? const [
          TdsDarkColors.chartCategorical1,
          TdsDarkColors.chartCategorical2,
          TdsDarkColors.chartCategorical3,
          TdsDarkColors.chartCategorical4,
          TdsDarkColors.chartCategorical5,
        ]
      : const [
          TdsLightColors.chartCategorical1,
          TdsLightColors.chartCategorical2,
          TdsLightColors.chartCategorical3,
          TdsLightColors.chartCategorical4,
          TdsLightColors.chartCategorical5,
        ];

  static List<Color> sequential(BuildContext context) => _isDark(context)
      ? const [
          TdsDarkColors.chartSequential1,
          TdsDarkColors.chartSequential2,
          TdsDarkColors.chartSequential3,
          TdsDarkColors.chartSequential4,
          TdsDarkColors.chartSequential5,
        ]
      : const [
          TdsLightColors.chartSequential1,
          TdsLightColors.chartSequential2,
          TdsLightColors.chartSequential3,
          TdsLightColors.chartSequential4,
          TdsLightColors.chartSequential5,
        ];

  static Color semantic(BuildContext context, TdsChartSemanticKind kind) {
    final scheme = Theme.of(context).colorScheme;
    final status = Theme.of(context).extension<TdsStatusColors>()!;
    return switch (kind) {
      TdsChartSemanticKind.neutral => scheme.onSurfaceVariant,
      TdsChartSemanticKind.success => status.success,
      TdsChartSemanticKind.warning => status.warning,
      TdsChartSemanticKind.error => status.error,
      TdsChartSemanticKind.info => status.info,
    };
  }

  static Color background(BuildContext context) => _isDark(context)
      ? TdsDarkColors.chartBackground
      : TdsLightColors.chartBackground;

  static bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;
}

abstract final class TdsTheme {
  static ThemeData get light =>
      _createTheme(Brightness.light, _TdsPalette.light);

  static ThemeData get dark => _createTheme(Brightness.dark, _TdsPalette.dark);

  static ThemeData _createTheme(Brightness brightness, _TdsPalette colors) {
    final scheme = _colorScheme(brightness, colors);
    final statusColors = TdsStatusColors(
      success: colors.success,
      onSuccess: colors.onSuccess,
      successContainer: colors.successContainer,
      onSuccessContainer: colors.onSuccessContainer,
      error: colors.error,
      onError: colors.onError,
      errorContainer: colors.errorContainer,
      onErrorContainer: colors.onErrorContainer,
      warning: colors.warning,
      onWarning: colors.onWarning,
      warningContainer: colors.warningContainer,
      onWarningContainer: colors.onWarningContainer,
      info: colors.info,
      onInfo: colors.onInfo,
      infoContainer: colors.infoContainer,
      onInfoContainer: colors.onInfoContainer,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: colors.background,
      canvasColor: colors.surface,
      dividerColor: colors.border,
      textTheme: _textTheme(colors.text),
      extensions: <ThemeExtension<dynamic>>[statusColors],
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            return states.contains(WidgetState.disabled)
                ? colors.disabledSurface
                : scheme.primary;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            return states.contains(WidgetState.disabled)
                ? colors.disabledText
                : scheme.onPrimary;
          }),
          minimumSize: WidgetStatePropertyAll(
            Size(0, TdsInteraction.targetMinimum),
          ),
          padding: WidgetStatePropertyAll(
            EdgeInsets.symmetric(
              horizontal: TdsComponents.buttonPaddingHorizontal,
            ),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(TdsComponents.buttonRadius),
            ),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            return states.contains(WidgetState.disabled)
                ? colors.disabledText
                : scheme.primary;
          }),
          minimumSize: WidgetStatePropertyAll(
            Size(0, TdsInteraction.targetMinimum),
          ),
          side: WidgetStatePropertyAll(BorderSide(color: colors.controlBorder)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(TdsComponents.buttonRadius),
            ),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            return states.contains(WidgetState.disabled)
                ? colors.disabledText
                : scheme.primary;
          }),
          minimumSize: WidgetStatePropertyAll(
            Size(0, TdsInteraction.targetMinimum),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: colors.surfaceRaised,
        contentPadding: EdgeInsets.symmetric(
          horizontal: TdsComponents.inputPaddingHorizontal,
          vertical: TdsSpacing.space3,
        ),
        border: _inputBorder(
          colors.controlBorder,
          TdsShape.borderWidthHairline,
        ),
        enabledBorder: _inputBorder(
          colors.controlBorder,
          TdsShape.borderWidthHairline,
        ),
        focusedBorder: _inputBorder(colors.focus, TdsShape.borderWidthStrong),
        errorBorder: _inputBorder(scheme.error, TdsShape.borderWidthStrong),
        focusedErrorBorder: _inputBorder(
          scheme.error,
          TdsShape.borderWidthStrong,
        ),
        disabledBorder: _inputBorder(
          colors.controlBorder,
          TdsShape.borderWidthHairline,
        ),
      ),
      cardTheme: CardThemeData(
        color: colors.surfaceRaised,
        surfaceTintColor: Colors.transparent,
        elevation: TdsComponents.cardElevation,
        margin: EdgeInsets.all(TdsSpacing.space2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(TdsComponents.cardRadius),
          side: BorderSide(color: colors.border),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.navigationBackground,
        indicatorColor: colors.navigationIndicator,
        elevation: TdsElevation.level0,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          return IconThemeData(
            color: states.contains(WidgetState.selected)
                ? colors.navigationSelectedForeground
                : colors.navigationUnselectedForeground,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          return TextStyle(
            color: states.contains(WidgetState.selected)
                ? colors.navigationSelectedForeground
                : colors.navigationUnselectedForeground,
            fontSize: TdsTypography.roleLabelSmallSize,
            fontWeight: _fontWeight(TdsTypography.roleLabelSmallWeight),
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colors.navigationBackground,
        indicatorColor: colors.navigationIndicator,
        selectedIconTheme: IconThemeData(
          color: colors.navigationSelectedForeground,
        ),
        unselectedIconTheme: IconThemeData(
          color: colors.navigationUnselectedForeground,
        ),
        selectedLabelTextStyle: TextStyle(
          color: colors.navigationSelectedForeground,
          fontSize: TdsTypography.roleLabelSmallSize,
          fontWeight: _fontWeight(TdsTypography.roleLabelSmallWeight),
        ),
        unselectedLabelTextStyle: TextStyle(
          color: colors.navigationUnselectedForeground,
          fontSize: TdsTypography.roleLabelSmallSize,
          fontWeight: _fontWeight(TdsTypography.roleLabelSmallWeight),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: colors.primary,
        unselectedLabelColor: colors.textSecondary,
        indicatorColor: colors.primary,
        dividerColor: colors.border,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surfaceRaised,
        surfaceTintColor: Colors.transparent,
        elevation: TdsComponents.dialogElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(TdsComponents.dialogRadius),
          side: BorderSide(color: colors.border),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        checkColor: WidgetStatePropertyAll(colors.onPrimary),
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colors.disabledSurface;
          }
          if (states.contains(WidgetState.selected)) return colors.primary;
          return Colors.transparent;
        }),
        side: BorderSide(color: colors.controlBorder),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colors.disabledText;
          }
          return states.contains(WidgetState.selected)
              ? colors.primary
              : colors.controlBorder;
        }),
      ),
    );
  }

  static ColorScheme _colorScheme(Brightness brightness, _TdsPalette colors) {
    return ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.primaryContainer,
      onPrimaryContainer: colors.onPrimaryContainer,
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      tertiary: colors.accent,
      onTertiary: colors.onAccent,
      error: colors.error,
      onError: colors.onError,
      errorContainer: colors.errorContainer,
      onErrorContainer: colors.onErrorContainer,
      surface: colors.surface,
      onSurface: colors.text,
      onSurfaceVariant: colors.textSecondary,
      outline: colors.controlBorder,
      outlineVariant: colors.borderStrong,
      shadow: colors.text,
      scrim: colors.text,
      inverseSurface: colors.text,
      onInverseSurface: colors.surface,
      inversePrimary: brightness == Brightness.light
          ? TdsDarkColors.primary
          : TdsLightColors.primary,
      surfaceTint: colors.primary,
      surfaceContainerLowest: colors.background,
      surfaceContainerLow: colors.surfaceSubtle,
      surfaceContainer: colors.surfaceRaised,
      surfaceContainerHigh: colors.surfaceRaised,
      surfaceContainerHighest: colors.surfaceSunken,
    );
  }

  static InputBorder _inputBorder(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(TdsComponents.inputRadius),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  static TextTheme _textTheme(Color foreground) {
    final serif = TdsTypography.familySerif.split(',').first.trim();
    return TextTheme(
      displayLarge: _textStyle(
        TdsTypography.roleDisplayLargeSize,
        TdsTypography.roleDisplayLargeWeight,
        TdsTypography.roleDisplayLargeLineHeight,
        foreground,
        fontFamily: serif,
      ),
      headlineLarge: _textStyle(
        TdsTypography.roleHeadlineLargeSize,
        TdsTypography.roleHeadlineLargeWeight,
        TdsTypography.roleHeadlineLargeLineHeight,
        foreground,
        fontFamily: serif,
      ),
      headlineMedium: _textStyle(
        TdsTypography.roleHeadlineMediumSize,
        TdsTypography.roleHeadlineMediumWeight,
        TdsTypography.roleHeadlineMediumLineHeight,
        foreground,
        fontFamily: serif,
      ),
      titleLarge: _textStyle(
        TdsTypography.roleTitleLargeSize,
        TdsTypography.roleTitleLargeWeight,
        TdsTypography.roleTitleLargeLineHeight,
        foreground,
      ),
      titleMedium: _textStyle(
        TdsTypography.roleTitleMediumSize,
        TdsTypography.roleTitleMediumWeight,
        TdsTypography.roleTitleMediumLineHeight,
        foreground,
      ),
      bodyLarge: _textStyle(
        TdsTypography.roleBodyLargeSize,
        TdsTypography.roleBodyLargeWeight,
        TdsTypography.roleBodyLargeLineHeight,
        foreground,
      ),
      bodyMedium: _textStyle(
        TdsTypography.roleBodyMediumSize,
        TdsTypography.roleBodyMediumWeight,
        TdsTypography.roleBodyMediumLineHeight,
        foreground,
      ),
      bodySmall: _textStyle(
        TdsTypography.roleBodySmallSize,
        TdsTypography.roleBodySmallWeight,
        TdsTypography.roleBodySmallLineHeight,
        foreground,
      ),
      labelLarge: _textStyle(
        TdsTypography.roleLabelLargeSize,
        TdsTypography.roleLabelLargeWeight,
        TdsTypography.roleLabelLargeLineHeight,
        foreground,
      ),
      labelMedium: _textStyle(
        TdsTypography.roleLabelMediumSize,
        TdsTypography.roleLabelMediumWeight,
        TdsTypography.roleLabelMediumLineHeight,
        foreground,
      ),
      labelSmall: _textStyle(
        TdsTypography.roleLabelSmallSize,
        TdsTypography.roleLabelSmallWeight,
        TdsTypography.roleLabelSmallLineHeight,
        foreground,
      ),
    );
  }

  static TextStyle _textStyle(
    double size,
    int weight,
    double lineHeight,
    Color color, {
    String? fontFamily,
  }) {
    return TextStyle(
      color: color,
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: _fontWeight(weight),
      height: lineHeight,
    );
  }

  static FontWeight _fontWeight(int weight) {
    return switch (weight) {
      700 => FontWeight.w700,
      500 => FontWeight.w500,
      _ => FontWeight.w400,
    };
  }
}

abstract final class TdsButtonStyles {
  static ButtonStyle secondary(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = Theme.of(context).brightness == Brightness.dark
        ? _TdsPalette.dark
        : _TdsPalette.light;
    return ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.disabled)
            ? colors.disabledSurface
            : scheme.secondary;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.disabled)
            ? colors.disabledText
            : scheme.onSecondary;
      }),
      minimumSize: WidgetStatePropertyAll(
        Size(0, TdsInteraction.targetMinimum),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(TdsComponents.buttonRadius),
        ),
      ),
    );
  }

  static ButtonStyle destructive(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = Theme.of(context).brightness == Brightness.dark
        ? _TdsPalette.dark
        : _TdsPalette.light;
    return ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.disabled)
            ? colors.disabledSurface
            : scheme.error;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.disabled)
            ? colors.disabledText
            : scheme.onError;
      }),
      minimumSize: WidgetStatePropertyAll(
        Size(0, TdsInteraction.targetMinimum),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(TdsComponents.buttonRadius),
        ),
      ),
    );
  }
}

enum TdsStatusKind { success, warning, error, info }

class TdsStatusBanner extends StatelessWidget {
  const TdsStatusBanner({
    required this.kind,
    required this.title,
    required this.message,
    super.key,
    this.action,
  });

  final TdsStatusKind kind;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final status = Theme.of(context).extension<TdsStatusColors>()!;
    final (foreground, background, icon) = switch (kind) {
      TdsStatusKind.success => (
        status.onSuccessContainer,
        status.successContainer,
        Icons.check_circle_outline,
      ),
      TdsStatusKind.warning => (
        status.onWarningContainer,
        status.warningContainer,
        Icons.warning_amber_outlined,
      ),
      TdsStatusKind.error => (
        status.onErrorContainer,
        status.errorContainer,
        Icons.error_outline,
      ),
      TdsStatusKind.info => (
        status.onInfoContainer,
        status.infoContainer,
        Icons.info_outline,
      ),
    };
    final resolvedForeground = kind == TdsStatusKind.error
        ? scheme.onErrorContainer
        : foreground;

    return Semantics(
      container: true,
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(TdsSpacing.space4),
        decoration: BoxDecoration(
          color: background,
          border: Border.all(color: foreground),
          borderRadius: BorderRadius.circular(TdsShape.radiusMedium),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: resolvedForeground),
            SizedBox(width: TdsSpacing.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: resolvedForeground,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: TdsSpacing.space1),
                  Text(message, style: TextStyle(color: resolvedForeground)),
                  if (action != null) ...[
                    SizedBox(height: TdsSpacing.space3),
                    action!,
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TdsLoadingButton extends StatelessWidget {
  const TdsLoadingButton({
    required this.onPressed,
    required this.child,
    super.key,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: isLoading ? null : onPressed,
      child: Semantics(
        liveRegion: isLoading,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isLoading) ...[
              ExcludeSemantics(
                child: SizedBox.square(
                  dimension: TdsComponents.progressSpinnerSize,
                  child: CircularProgressIndicator(
                    strokeWidth: TdsShape.borderWidthStrong,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
              ),
              SizedBox(width: TdsSpacing.space2),
              const Text('Working…'),
              SizedBox(width: TdsSpacing.space2),
            ],
            child,
          ],
        ),
      ),
    );
  }
}

class TdsMetricCard extends StatelessWidget {
  const TdsMetricCard({
    required this.label,
    required this.value,
    super.key,
    this.supportingText,
  });

  final String label;
  final String value;
  final String? supportingText;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).brightness == Brightness.dark
        ? _TdsPalette.dark
        : _TdsPalette.light;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: Container(
        padding: EdgeInsets.all(TdsComponents.metricPadding),
        decoration: BoxDecoration(
          color: palette.metricSurface,
          border: Border.all(
            color: palette.metricBorder,
            width: TdsShape.borderWidthHairline,
          ),
          borderRadius: BorderRadius.circular(TdsComponents.metricRadius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TdsTextStyles.metricLabel(context)),
            SizedBox(height: TdsSpacing.space2),
            Text(
              value,
              softWrap: true,
              style: TdsTextStyles.metricValue(context),
            ),
            if (supportingText != null) ...[
              SizedBox(height: TdsSpacing.space2),
              Text(supportingText!, style: Theme.of(context).textTheme.bodySmall),
            ],
          ],
        ),
      ),
    );
  }
}

class TdsMetricGrid extends StatelessWidget {
  const TdsMetricGrid({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (children.isEmpty) return const SizedBox.shrink();
        final gap = TdsComponents.metricGap;
        if (!constraints.maxWidth.isFinite) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var index = 0; index < children.length; index++) ...[
                if (index > 0) SizedBox(height: gap),
                children[index],
              ],
            ],
          );
        }

        final scaler = MediaQuery.textScalerOf(context);
        final valueScale =
            scaler.scale(TdsTypography.roleMetricValueSize) /
            TdsTypography.roleMetricValueSize;
        final minimumCardWidth =
            TdsComponents.metricMinWidth * (valueScale > 1 ? valueScale : 1);
        final availableColumns =
            ((constraints.maxWidth + gap) / (minimumCardWidth + gap))
                .floor()
                .clamp(1, TdsComponents.metricMaxColumns)
                .toInt();
        final columns = children.length < availableColumns
            ? children.length
            : availableColumns;
        final cardWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;

        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final child in children)
              SizedBox(width: cardWidth, child: child),
          ],
        );
      },
    );
  }
}

class TdsEmptyState extends StatelessWidget {
  const TdsEmptyState({
    required this.title,
    required this.message,
    super.key,
    this.icon = Icons.inbox_outlined,
    this.action,
  });

  final String title;
  final String message;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: EdgeInsets.all(TdsSpacing.space5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: theme.colorScheme.primary, size: 32),
            SizedBox(height: TdsSpacing.space3),
            Text(title, style: theme.textTheme.titleLarge),
            SizedBox(height: TdsSpacing.space2),
            Text(message, style: theme.textTheme.bodyMedium),
            if (action != null) ...[
              SizedBox(height: TdsSpacing.space4),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

class _TdsPalette {
  const _TdsPalette({
    required this.background,
    required this.surface,
    required this.surfaceRaised,
    required this.surfaceSubtle,
    required this.surfaceSunken,
    required this.metricSurface,
    required this.metricBorder,
    required this.chartBackground,
    required this.navigationBackground,
    required this.navigationIndicator,
    required this.navigationSelectedForeground,
    required this.navigationUnselectedForeground,
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondary,
    required this.onSecondary,
    required this.accent,
    required this.onAccent,
    required this.text,
    required this.textSecondary,
    required this.border,
    required this.borderStrong,
    required this.controlBorder,
    required this.focus,
    required this.disabledText,
    required this.disabledSurface,
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.error,
    required this.onError,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.info,
    required this.onInfo,
    required this.infoContainer,
    required this.onInfoContainer,
  });

  final Color background;
  final Color surface;
  final Color surfaceRaised;
  final Color surfaceSubtle;
  final Color surfaceSunken;
  final Color metricSurface;
  final Color metricBorder;
  final Color chartBackground;
  final Color navigationBackground;
  final Color navigationIndicator;
  final Color navigationSelectedForeground;
  final Color navigationUnselectedForeground;
  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color secondary;
  final Color onSecondary;
  final Color accent;
  final Color onAccent;
  final Color text;
  final Color textSecondary;
  final Color border;
  final Color borderStrong;
  final Color controlBorder;
  final Color focus;
  final Color disabledText;
  final Color disabledSurface;
  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color onWarningContainer;
  final Color error;
  final Color onError;
  final Color errorContainer;
  final Color onErrorContainer;
  final Color info;
  final Color onInfo;
  final Color infoContainer;
  final Color onInfoContainer;

  static const light = _TdsPalette(
    background: TdsLightColors.background,
    surface: TdsLightColors.surface,
    surfaceRaised: TdsLightColors.surfaceRaised,
    surfaceSubtle: TdsLightColors.surfaceSubtle,
    surfaceSunken: TdsLightColors.surfaceSunken,
    metricSurface: TdsLightColors.metricSurface,
    metricBorder: TdsLightColors.metricBorder,
    chartBackground: TdsLightColors.chartBackground,
    navigationBackground: TdsLightColors.navigationBackground,
    navigationIndicator: TdsLightColors.navigationIndicator,
    navigationSelectedForeground:
        TdsLightColors.navigationSelectedForeground,
    navigationUnselectedForeground:
        TdsLightColors.navigationUnselectedForeground,
    primary: TdsLightColors.primary,
    onPrimary: TdsLightColors.onPrimary,
    primaryContainer: TdsLightColors.primaryContainer,
    onPrimaryContainer: TdsLightColors.onPrimaryContainer,
    secondary: TdsLightColors.secondary,
    onSecondary: TdsLightColors.onSecondary,
    accent: TdsLightColors.accent,
    onAccent: TdsLightColors.onAccent,
    text: TdsLightColors.text,
    textSecondary: TdsLightColors.textSecondary,
    border: TdsLightColors.border,
    borderStrong: TdsLightColors.borderStrong,
    controlBorder: TdsLightColors.controlBorder,
    focus: TdsLightColors.focus,
    disabledText: TdsLightColors.disabledText,
    disabledSurface: TdsLightColors.disabledSurface,
    success: TdsLightColors.success,
    onSuccess: TdsLightColors.onSuccess,
    successContainer: TdsLightColors.successContainer,
    onSuccessContainer: TdsLightColors.onSuccessContainer,
    warning: TdsLightColors.warning,
    onWarning: TdsLightColors.onWarning,
    warningContainer: TdsLightColors.warningContainer,
    onWarningContainer: TdsLightColors.onWarningContainer,
    error: TdsLightColors.error,
    onError: TdsLightColors.onError,
    errorContainer: TdsLightColors.errorContainer,
    onErrorContainer: TdsLightColors.onErrorContainer,
    info: TdsLightColors.info,
    onInfo: TdsLightColors.onInfo,
    infoContainer: TdsLightColors.infoContainer,
    onInfoContainer: TdsLightColors.onInfoContainer,
  );

  static const dark = _TdsPalette(
    background: TdsDarkColors.background,
    surface: TdsDarkColors.surface,
    surfaceRaised: TdsDarkColors.surfaceRaised,
    surfaceSubtle: TdsDarkColors.surfaceSubtle,
    surfaceSunken: TdsDarkColors.surfaceSunken,
    metricSurface: TdsDarkColors.metricSurface,
    metricBorder: TdsDarkColors.metricBorder,
    chartBackground: TdsDarkColors.chartBackground,
    navigationBackground: TdsDarkColors.navigationBackground,
    navigationIndicator: TdsDarkColors.navigationIndicator,
    navigationSelectedForeground:
        TdsDarkColors.navigationSelectedForeground,
    navigationUnselectedForeground:
        TdsDarkColors.navigationUnselectedForeground,
    primary: TdsDarkColors.primary,
    onPrimary: TdsDarkColors.onPrimary,
    primaryContainer: TdsDarkColors.primaryContainer,
    onPrimaryContainer: TdsDarkColors.onPrimaryContainer,
    secondary: TdsDarkColors.secondary,
    onSecondary: TdsDarkColors.onSecondary,
    accent: TdsDarkColors.accent,
    onAccent: TdsDarkColors.onAccent,
    text: TdsDarkColors.text,
    textSecondary: TdsDarkColors.textSecondary,
    border: TdsDarkColors.border,
    borderStrong: TdsDarkColors.borderStrong,
    controlBorder: TdsDarkColors.controlBorder,
    focus: TdsDarkColors.focus,
    disabledText: TdsDarkColors.disabledText,
    disabledSurface: TdsDarkColors.disabledSurface,
    success: TdsDarkColors.success,
    onSuccess: TdsDarkColors.onSuccess,
    successContainer: TdsDarkColors.successContainer,
    onSuccessContainer: TdsDarkColors.onSuccessContainer,
    warning: TdsDarkColors.warning,
    onWarning: TdsDarkColors.onWarning,
    warningContainer: TdsDarkColors.warningContainer,
    onWarningContainer: TdsDarkColors.onWarningContainer,
    error: TdsDarkColors.error,
    onError: TdsDarkColors.onError,
    errorContainer: TdsDarkColors.errorContainer,
    onErrorContainer: TdsDarkColors.onErrorContainer,
    info: TdsDarkColors.info,
    onInfo: TdsDarkColors.onInfo,
    infoContainer: TdsDarkColors.infoContainer,
    onInfoContainer: TdsDarkColors.onInfoContainer,
  );
}
