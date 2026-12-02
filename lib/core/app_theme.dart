import 'package:material_ui/material_ui.dart';

import 'theme/argus_tokens.dart';
import 'theme/argus_typography.dart';

export 'theme/argus_tokens.dart';
export 'theme/argus_typography.dart';

const _sharp = RoundedRectangleBorder(borderRadius: BorderRadius.zero);

const _colorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: ArgusColors.signal,
  onPrimary: ArgusColors.ink,
  primaryContainer: ArgusColors.signalDeep,
  onPrimaryContainer: ArgusColors.ink,
  secondary: ArgusColors.phosphorDim,
  onSecondary: ArgusColors.ink,
  error: ArgusColors.alert,
  onError: ArgusColors.ink,
  surface: ArgusColors.bg100,
  onSurface: ArgusColors.phosphor,
  onSurfaceVariant: ArgusColors.phosphorDim,
  surfaceContainerLowest: ArgusColors.bg000,
  surfaceContainerLow: ArgusColors.bg100,
  surfaceContainer: ArgusColors.bg200,
  surfaceContainerHigh: ArgusColors.bg300,
  surfaceContainerHighest: ArgusColors.bg400,
  outline: ArgusColors.line,
  outlineVariant: ArgusColors.line,
);

final ThemeData appTheme = ThemeData(
  brightness: Brightness.dark,
  colorScheme: _colorScheme,
  scaffoldBackgroundColor: ArgusColors.bg100,
  fontFamily: ArgusText.interface,
  splashFactory: NoSplash.splashFactory,
  textTheme: TextTheme(
    displayLarge: ArgusText.displayHero,
    displayMedium: ArgusText.displayTitle,
    headlineSmall: ArgusText.displayHeading,
    titleMedium: ArgusText.label,
    labelLarge: ArgusText.label,
    bodyLarge: ArgusText.body,
    bodyMedium: ArgusText.body,
    bodySmall: ArgusText.caption.copyWith(color: ArgusColors.phosphorDim),
    labelSmall: ArgusText.tab,
  ),
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: ArgusColors.signal,
    selectionColor: Color(0x66F07818),
    selectionHandleColor: ArgusColors.signal,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: ArgusColors.bg100,
    foregroundColor: ArgusColors.phosphor,
    elevation: 0,
    scrolledUnderElevation: 0,
    titleTextStyle: ArgusText.displayHeading,
  ),
  dividerTheme: const DividerThemeData(
    color: ArgusColors.line,
    thickness: ArgusSize.strokeHair,
    space: ArgusSize.strokeHair,
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: ArgusColors.signal,
      foregroundColor: ArgusColors.ink,
      disabledBackgroundColor: ArgusColors.signal.withValues(
        alpha: ArgusSize.opacityDisabled,
      ),
      disabledForegroundColor: ArgusColors.ink,
      minimumSize: const Size(ArgusSize.touch, ArgusSize.touch),
      padding: const EdgeInsets.symmetric(horizontal: ArgusSpace.s6),
      shape: _sharp,
      textStyle: ArgusText.label,
    ).copyWith(
      overlayColor: WidgetStatePropertyAll(
        ArgusColors.signalDeep.withValues(alpha: 0.6),
      ),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: ArgusColors.phosphor,
      minimumSize: const Size(ArgusSize.touch, ArgusSize.touch),
      padding: const EdgeInsets.symmetric(horizontal: ArgusSpace.s6),
      shape: _sharp,
      side: const BorderSide(color: ArgusColors.line),
      textStyle: ArgusText.label,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: ArgusColors.signal,
      minimumSize: const Size(ArgusSize.touch, ArgusSize.touch),
      shape: _sharp,
      textStyle: ArgusText.label,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: ArgusColors.bg300,
    isDense: true,
    constraints: const BoxConstraints(minHeight: ArgusSize.field),
    contentPadding: const EdgeInsets.symmetric(
      horizontal: ArgusSpace.s3,
      vertical: ArgusSpace.s3,
    ),
    hintStyle: ArgusText.dataMd.copyWith(color: ArgusColors.phosphorFaint),
    labelStyle: ArgusText.caption.copyWith(color: ArgusColors.phosphorDim),
    floatingLabelStyle: ArgusText.caption.copyWith(
      color: ArgusColors.signalHot,
    ),
    errorStyle: ArgusText.dataSm.copyWith(color: ArgusColors.alert),
    border: const OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: ArgusColors.line),
    ),
    enabledBorder: const OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: ArgusColors.line),
    ),
    focusedBorder: const OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(
        color: ArgusColors.signalHot,
        width: ArgusSize.strokeBold,
      ),
    ),
    errorBorder: const OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: ArgusColors.alert),
    ),
    focusedErrorBorder: const OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(
        color: ArgusColors.alert,
        width: ArgusSize.strokeBold,
      ),
    ),
  ),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: ArgusColors.signal,
    linearTrackColor: ArgusColors.bg300,
  ),
  cardTheme: const CardThemeData(
    color: ArgusColors.bg300,
    elevation: 0,
    margin: EdgeInsets.zero,
    shape: _sharp,
  ),
  snackBarTheme: SnackBarThemeData(
    backgroundColor: ArgusColors.bg300,
    contentTextStyle: ArgusText.dataMd,
    shape: _sharp,
    behavior: SnackBarBehavior.floating,
  ),
);
