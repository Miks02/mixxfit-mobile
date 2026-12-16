import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_palette.dart';
import 'app_spacing.dart';

/// MixxFit theme, mirroring the web app (mixxfit-web, Tailwind defaults + Inter).
abstract final class AppTheme {
  static const String fontFamily = 'Inter';

  /// Release/profile: built once and reused, so rebuilding MaterialApp never
  /// sees a "new" theme (ThemeData holds WidgetStateProperty closures, which
  /// are never ==, so a fresh build would always trigger a theme animation).
  /// Debug: rebuilt on every access so hot reload picks up color edits.
  static ThemeData get light =>
      kDebugMode ? _build(_lightScheme, AppColors.light) : _light;
  static ThemeData get dark =>
      kDebugMode ? _build(_darkScheme, AppColors.dark) : _dark;

  static final ThemeData _light = _build(_lightScheme, AppColors.light);
  static final ThemeData _dark = _build(_darkScheme, AppColors.dark);

  /// Drawer background in light mode: brand yellow (like the app bar).
  /// Dark mode uses the normal dark surface (neutral-900).
  static const Color lightDrawerColor = AppPalette.yellow500;

  /// Theme for the drawer's CONTENT.
  /// - Light: dark text/icons on yellow (a yellow switch track would vanish
  ///   on yellow, so the track is dark), red-900 for Logout. Text 7.6:1.
  /// - Dark: simply the regular dark theme (drawer = dark surface).
  /// Use: `Theme(data: AppTheme.drawerPanel(brightness), child: ...)`.
  static ThemeData drawerPanel(Brightness brightness) {
    if (brightness == Brightness.dark) return dark;
    return kDebugMode
        ? _build(_drawerPanelScheme, AppColors.light)
        : _lightDrawerPanel;
  }

  static final ThemeData _lightDrawerPanel = _build(
    _drawerPanelScheme,
    AppColors.light,
  );

  static ColorScheme get _drawerPanelScheme => _lightScheme.copyWith(
    surface: lightDrawerColor,
    surfaceDim: lightDrawerColor,
    surfaceContainerLow: lightDrawerColor,
    onSurface: AppPalette.slate800,
    onSurfaceVariant: AppPalette.slate700,
    primary: AppPalette.slate800, // switch track when on
    onPrimary: lightDrawerColor, // switch thumb when on
    outlineVariant: AppPalette.yellow600, // dividers, card border
    error: AppPalette.red900,
  );

  // ---------------------------------------------------------------------------
  // Color schemes
  // ---------------------------------------------------------------------------

  // Getters (not `static final`) so hot reload picks up edits in debug.
  static ColorScheme get _lightScheme => ColorScheme(
    brightness: Brightness.light,
    // Brand yellow with dark slate text on top (web never uses white on yellow).
    primary: AppPalette.yellow500,
    onPrimary: AppPalette.slate800,
    primaryContainer: AppPalette.yellow400,
    onPrimaryContainer: AppPalette.slate800,
    inversePrimary: AppPalette.yellow600,
    secondary: AppPalette.amber400,
    onSecondary: AppPalette.slate800,
    secondaryContainer: AppPalette.amber100,
    onSecondaryContainer: AppPalette.amber700,
    // red-700, not the web's red-600: error text under inputs must reach
    // 4.5:1 on the page background (red-600: 3.5:1, red-700: 4.7:1).
    error: AppPalette.red700,
    onError: AppPalette.white,
    errorContainer: AppPalette.red50,
    onErrorContainer: AppPalette.red700,
    // Cards, panels, modals: bg-slate-200.
    surface: AppPalette.slate200,
    onSurface: AppPalette.slate800,
    // slate-700, not the web's slate-600: muted text also sits directly on
    // the page background (7.6:1 there).
    onSurfaceVariant: AppPalette.slate700,
    // Page background (scaffold): slate-300 at 80% over white = #D5DDE7.
    // The web body uses slate-400/80; lightened for the mobile layout.
    surfaceDim: Color.alphaBlend(
      AppPalette.slate300.withValues(alpha: 0.8),
      AppPalette.white,
    ),
    surfaceBright: AppPalette.white,
    surfaceContainerLowest: AppPalette.white, // inputs, list rows (from-white)
    surfaceContainerLow: AppPalette.slate50, // list rows (to-slate-50)
    surfaceContainer: AppPalette.slate100, // small pills
    surfaceContainerHigh: AppPalette.slate300, // weight cards
    surfaceContainerHighest: AppPalette.slate300,
    // slate-500, not the web's placeholder-slate-400: 4.8:1 on white inputs
    // (slate-400: 2.6:1). Also switch/segmented outlines, drag handle.
    outline: AppPalette.slate500,
    outlineVariant: AppPalette.slate300, // input borders, dividers
    inverseSurface: AppPalette.slate800,
    onInverseSurface: AppPalette.slate100,
    scrim: AppPalette.slate700, // modal backdrop (used at 40%)
    shadow: Colors.black,
    surfaceTint: Colors.transparent,
  );

  /// Dark theme (the web has none). Neutral grays, no blue tint; elevation =
  /// lighter gray (page 950 -> cards 900 -> raised 800 -> highest 700).
  /// Containers are 16% accent tints over neutral-900 with light text (~10:1).
  static ColorScheme get _darkScheme => ColorScheme(
    brightness: Brightness.dark,
    primary: AppPalette.yellow500,
    onPrimary: AppPalette.neutral950,
    primaryContainer: AppPalette.yellow600,
    onPrimaryContainer: AppPalette.neutral950,
    inversePrimary: AppPalette.yellow600,
    secondary: AppPalette.amber400,
    onSecondary: AppPalette.neutral950,
    secondaryContainer: _tint(AppPalette.amber400),
    onSecondaryContainer: AppPalette.amber200,
    error: AppPalette.red400,
    onError: AppPalette.neutral950,
    errorContainer: _tint(AppPalette.red400),
    onErrorContainer: AppPalette.red200,
    surface: AppPalette.neutral900, // cards, dialogs, sheets, app bar
    onSurface: AppPalette.neutral100, // 16:1 on cards
    onSurfaceVariant: AppPalette.neutral400, // 7:1 on cards
    surfaceDim: AppPalette.neutral950, // page background
    surfaceBright: AppPalette.neutral700,
    surfaceContainerLowest: AppPalette.neutral950, // inputs (inset look)
    surfaceContainerLow: AppPalette.neutral900,
    surfaceContainer: AppPalette.neutral800, // nav bar, raised elements
    surfaceContainerHigh: AppPalette.neutral800,
    surfaceContainerHighest: AppPalette.neutral700,
    outline: AppPalette.neutral500, // outlines, drag handle
    outlineVariant: AppPalette.neutral700, // input borders, dividers
    inverseSurface: AppPalette.neutral100,
    onInverseSurface: AppPalette.neutral900,
    scrim: Colors.black,
    shadow: Colors.black,
    surfaceTint: Colors.transparent,
  );

  /// 16% of [accent] over neutral-900: a dark, tinted container.
  static Color _tint(Color accent) =>
      Color.alphaBlend(accent.withValues(alpha: 0.16), AppPalette.neutral900);

  // ---------------------------------------------------------------------------
  // Typography: Tailwind sizes / line-heights, letter-spacing 0 like the web.
  // ---------------------------------------------------------------------------

  static TextStyle _style(double size, double lineHeightPx, FontWeight weight) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      height: lineHeightPx / size,
      fontWeight: weight,
      letterSpacing: 0,
    );
  }

  static TextTheme get _textTheme => TextTheme(
    displayLarge: _style(60, 60, FontWeight.w700), // text-6xl
    displayMedium: _style(48, 48, FontWeight.w600), // text-5xl (auth titles)
    displaySmall: _style(36, 40, FontWeight.w600), // text-4xl
    headlineLarge: _style(30, 36, FontWeight.w600), // text-3xl (page title)
    headlineMedium: _style(24, 32, FontWeight.w600), // text-2xl (card titles)
    headlineSmall: _style(20, 28, FontWeight.w700), // text-xl bold (sections)
    titleLarge: _style(20, 28, FontWeight.w600), // text-xl semibold
    titleMedium: _style(18, 28, FontWeight.w600), // text-lg semibold (buttons)
    titleSmall: _style(16, 24, FontWeight.w600), // text-base semibold
    bodyLarge: _style(16, 24, FontWeight.w400), // text-base
    bodyMedium: _style(14, 20, FontWeight.w400), // text-sm
    bodySmall: _style(12, 16, FontWeight.w400), // text-xs
    labelLarge: _style(14, 20, FontWeight.w500), // text-sm font-medium
    // Form labels: text-xs font-bold uppercase tracking-wide (0.025em).
    labelMedium: _style(12, 16, FontWeight.w700).copyWith(letterSpacing: 0.3),
    labelSmall: _style(12, 16, FontWeight.w500), // text-xs font-medium
  );

  // ---------------------------------------------------------------------------
  // Builder
  // ---------------------------------------------------------------------------

  static ThemeData _build(ColorScheme cs, AppColors appColors) {
    final isDark = cs.brightness == Brightness.dark;
    final text = _textTheme.apply(
      bodyColor: cs.onSurface,
      displayColor: cs.onSurface,
    );

    // Light: brand-yellow bars like the web. Dark: neutral bars with yellow
    // accents, so a full-width yellow bar doesn't glare at night.
    final barBackground = isDark ? cs.surface : cs.primary;
    final barForeground = isDark ? cs.onSurface : cs.onPrimary;
    // Bottom nav one step lighter than the app bar/page in dark mode.
    final navBackground = isDark ? cs.surfaceContainer : cs.primary;
    final navIconColor = isDark ? cs.primary : cs.onPrimary;
    // Selected tab = green icon, no indicator. emerald-800 is the lightest
    // green with >= 3:1 on the yellow bar (4.0:1); dark: emerald-400 on
    // neutral-800 (7.9:1).
    final navSelectedColor = isDark
        ? AppPalette.emerald400
        : AppPalette.emerald800;
    // Drawer / bottom sheet: distinct from the page so the edge shows
    // (light: slate-50 over the page; dark: neutral-900 over neutral-950).
    final overlaySurface = isDark ? cs.surface : cs.surfaceContainerLow;
    // Foreground for "selected" marks drawn ON surfaces (radio dot, tab
    // indicator, caret, today in pickers). Yellow is only 1.4-1.9:1 on light
    // surfaces, so light mode uses dark slate (10:1+); yellow stays a FILL
    // (checkbox, slider track, selected day). Dark mode: yellow reads (9:1).
    final selection = isDark ? cs.primary : cs.onSurface;
    // Floating menus: white in light mode, raised gray in dark mode.
    final menuSurface = isDark
        ? cs.surfaceContainer
        : cs.surfaceContainerLowest;
    WidgetStateProperty<T> selected<T>(T on, T off) =>
        WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? on : off,
        );
    // Material's standard disabled treatment.
    final disabledFg = cs.onSurface.withValues(alpha: 0.38);
    final disabledBg = cs.onSurface.withValues(alpha: 0.12);
    bool isDisabled(Set<WidgetState> s) => s.contains(WidgetState.disabled);
    bool isSelected(Set<WidgetState> s) => s.contains(WidgetState.selected);

    const buttonPadding = EdgeInsets.symmetric(
      horizontal: AppSpacing.xxl,
      vertical: AppSpacing.lg,
    );
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.sm), // rounded-md
    );

    OutlineInputBorder inputBorder(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.md), // rounded-lg
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return ThemeData(
      useMaterial3: true,
      brightness: cs.brightness,
      colorScheme: cs,
      fontFamily: fontFamily,
      textTheme: text,
      scaffoldBackgroundColor: cs.surfaceDim,
      canvasColor: cs.surface,
      dividerColor: cs.outline,
      extensions: <ThemeExtension<dynamic>>[appColors],

      dividerTheme: DividerThemeData(
        color: cs.outlineVariant,
        thickness: 1,
        space: 1,
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: cs.primary,
        linearTrackColor: cs.outlineVariant,
        circularTrackColor: cs.outlineVariant,
      ),

      // Caret + selection handles must be visible on white inputs.
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: selection,
        selectionColor: cs.primary.withValues(alpha: 0.4),
        selectionHandleColor: selection,
      ),

      // ---- Selection controls ------------------------------------------------
      // Yellow fill + dark check: the check carries the contrast.
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => !isSelected(s)
              ? Colors.transparent
              : isDisabled(s)
              ? disabledFg
              : cs.primary,
        ),
        checkColor: WidgetStateProperty.resolveWith(
          (s) => isDisabled(s) ? cs.surface : cs.onPrimary,
        ),
        side: WidgetStateBorderSide.resolveWith(
          (s) => isSelected(s)
              ? BorderSide.none
              : BorderSide(
                  color: isDisabled(s) ? disabledFg : cs.onSurfaceVariant,
                  width: 2,
                ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xs),
        ),
      ),

      // Radio is just a ring + dot (no fill), so it uses the selection color.
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => isDisabled(s)
              ? disabledFg
              : isSelected(s)
              ? selection
              : cs.onSurfaceVariant,
        ),
      ),

      switchTheme: SwitchThemeData(
        trackColor: WidgetStateProperty.resolveWith(
          (s) => isDisabled(s)
              ? disabledBg
              : isSelected(s)
              ? cs.primary
              : cs.surfaceContainerHighest,
        ),
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => isDisabled(s)
              ? (isSelected(s) ? cs.surface : disabledFg)
              : isSelected(s)
              ? cs.onPrimary
              : cs.outline,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => isSelected(s)
              ? Colors.transparent
              : isDisabled(s)
              ? disabledBg
              : cs.outline,
        ),
      ),

      // Yellow active track (a fill) + a thumb that stands out on any surface.
      sliderTheme: SliderThemeData(
        activeTrackColor: cs.primary,
        inactiveTrackColor: cs.outlineVariant,
        thumbColor: selection,
        overlayColor: cs.primary.withValues(alpha: 0.2),
        activeTickMarkColor: cs.onPrimary,
        inactiveTickMarkColor: cs.onSurfaceVariant,
        valueIndicatorColor: cs.inverseSurface,
        valueIndicatorTextStyle: text.labelLarge?.copyWith(
          color: cs.onInverseSurface,
        ),
      ),

      // Same language as chips: selected = yellow fill + dark text.
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (s) => !isSelected(s)
                ? Colors.transparent
                : isDisabled(s)
                ? disabledBg
                : cs.primary,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (s) => isDisabled(s)
                ? disabledFg
                : isSelected(s)
                ? cs.onPrimary
                : cs.onSurface,
          ),
          iconColor: WidgetStateProperty.resolveWith(
            (s) => isDisabled(s)
                ? disabledFg
                : isSelected(s)
                ? cs.onPrimary
                : cs.onSurface,
          ),
          side: WidgetStatePropertyAll(BorderSide(color: cs.outline)),
          textStyle: WidgetStatePropertyAll(
            text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
          ),
        ),
      ),

      // ---- Tabs, lists, menus, tooltips ------------------------------------
      // Dark labels/indicator work on surfaces AND inside the yellow app bar.
      tabBarTheme: TabBarThemeData(
        labelColor: isDark ? cs.primary : cs.onSurface,
        unselectedLabelColor: cs.onSurfaceVariant,
        labelStyle: text.titleSmall,
        unselectedLabelStyle: text.titleSmall?.copyWith(
          fontWeight: FontWeight.w500,
        ),
        indicatorColor: selection,
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: cs.outlineVariant,
        overlayColor: WidgetStatePropertyAll(
          cs.primary.withValues(alpha: 0.12),
        ),
      ),

      listTileTheme: ListTileThemeData(
        iconColor: isDark ? cs.onSurfaceVariant : navIconColor,
        textColor: isDark ? cs.onSurface : navIconColor,
        titleTextStyle: _textTheme.titleSmall,
        subtitleTextStyle: _textTheme.bodySmall,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.xxl),
        ),
      ),

      // Expanded tiles default to the primary color (unreadable on light).
      expansionTileTheme: ExpansionTileThemeData(
        iconColor: cs.onSurface,
        textColor: cs.onSurface,
        collapsedIconColor: cs.onSurfaceVariant,
        collapsedTextColor: cs.onSurface,
        shape: const Border(),
        collapsedShape: const Border(),
      ),

      popupMenuTheme: PopupMenuThemeData(
        color: menuSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        textStyle: text.bodyLarge,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),

      // MenuAnchor / DropdownMenu lists.
      menuTheme: MenuThemeData(
        style: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(menuSurface),
          surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
          elevation: const WidgetStatePropertyAll(4),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
          ),
        ),
      ),

      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: cs.inverseSurface,
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        textStyle: text.bodySmall?.copyWith(color: cs.onInverseSurface),
      ),

      badgeTheme: BadgeThemeData(
        backgroundColor: cs.error,
        textColor: cs.onError,
      ),

      // ---- Pickers -----------------------------------------------------------
      // Header in brand yellow; selected day = yellow fill + dark text;
      // today = dark ring (light) / yellow ring (dark).
      datePickerTheme: DatePickerThemeData(
        backgroundColor: cs.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        headerBackgroundColor: cs.primary,
        headerForegroundColor: cs.onPrimary,
        headerHeadlineStyle: text.headlineMedium,
        headerHelpStyle: text.labelLarge,
        weekdayStyle: text.bodySmall?.copyWith(
          color: cs.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
        dayStyle: text.bodyMedium,
        dayForegroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? cs.onPrimary
              : states.contains(WidgetState.disabled)
              ? cs.onSurface.withValues(alpha: 0.38)
              : cs.onSurface,
        ),
        dayBackgroundColor: selected(cs.primary, Colors.transparent),
        dayOverlayColor: WidgetStatePropertyAll(
          cs.primary.withValues(alpha: 0.12),
        ),
        todayForegroundColor: selected(cs.onPrimary, selection),
        todayBackgroundColor: selected(cs.primary, Colors.transparent),
        todayBorder: BorderSide(color: selection),
        yearForegroundColor: selected(cs.onPrimary, cs.onSurface),
        yearBackgroundColor: selected(cs.primary, Colors.transparent),
        rangePickerBackgroundColor: cs.surface,
        rangePickerHeaderBackgroundColor: cs.primary,
        rangePickerHeaderForegroundColor: cs.onPrimary,
        rangeSelectionBackgroundColor: cs.primary.withValues(alpha: 0.3),
        dividerColor: cs.outlineVariant,
      ),

      timePickerTheme: TimePickerThemeData(
        backgroundColor: cs.surface,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        hourMinuteShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        hourMinuteColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? cs.primary
              : cs.surfaceContainerLowest,
        ),
        hourMinuteTextColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? cs.onPrimary
              : cs.onSurface,
        ),
        dialBackgroundColor: cs.surfaceContainerLowest,
        dialHandColor: cs.primary,
        dialTextColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? cs.onPrimary
              : cs.onSurface,
        ),
        dayPeriodColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? cs.primary
              : Colors.transparent,
        ),
        dayPeriodTextColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? cs.onPrimary
              : cs.onSurfaceVariant,
        ),
        dayPeriodBorderSide: BorderSide(color: cs.outline),
        entryModeIconColor: cs.onSurfaceVariant,
        helpTextStyle: text.labelLarge?.copyWith(color: cs.onSurfaceVariant),
      ),

      // Only the colors are used: the round "+" next to the pill nav.
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),

      // Mobile replacement for the web's centered modals (forms, filters).
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: overlaySurface,
        surfaceTintColor: Colors.transparent,
        modalBarrierColor: cs.scrim.withValues(alpha: 0.4),
        showDragHandle: true,
        dragHandleColor: cs.outline,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl),
          ),
        ),
      ),

      // Web: app-button default (yellow, slate-800 text, text-lg semibold,
      // py-4 px-6, rounded-md, disabled:opacity-50).
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: cs.primary,
          foregroundColor: cs.onPrimary,
          disabledBackgroundColor: cs.primary.withValues(alpha: 0.5),
          disabledForegroundColor: cs.onPrimary.withValues(alpha: 0.5),
          textStyle: text.titleMedium,
          padding: buttonPadding,
          shape: buttonShape,
        ),
      ),

      // Derived: the web has no outlined buttons.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: cs.onSurface,
          side: BorderSide(color: cs.outlineVariant),
          textStyle: text.titleMedium,
          padding: buttonPadding,
          shape: buttonShape,
        ),
      ),

      // Web: hover:text-amber-600 hover:bg-amber-50 style text actions.
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: cs.onSurface,
          overlayColor: cs.secondary,
          textStyle: text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
        ),
      ),

      // Web: bg-white rounded-lg border-slate-300 focus:ring-amber-400,
      // labels text-xs font-bold uppercase. Muted text slate-700 and errors
      // red-700 here (one step darker than the web) for 4.5:1 contrast.
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: cs.surfaceContainerLowest,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, // px-AppSpacing.xxs
          vertical: 10, // py-2.5
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelStyle: text.labelMedium?.copyWith(color: cs.onSurfaceVariant),
        floatingLabelStyle: text.labelMedium?.copyWith(
          color: cs.onSurfaceVariant,
        ),
        // Placeholder: light outline = slate-500 (4.8:1 on white); dark uses
        // neutral-400 (7.9:1) since neutral-500 is only 4.2:1 on the input.
        hintStyle: text.bodyMedium?.copyWith(
          color: isDark ? cs.onSurfaceVariant : cs.outline,
        ),
        helperStyle: text.bodySmall?.copyWith(color: cs.onSurfaceVariant),
        errorStyle: text.bodySmall?.copyWith(color: cs.error),
        prefixIconColor: cs.onSurfaceVariant,
        suffixIconColor: cs.onSurfaceVariant,
        border: inputBorder(cs.outlineVariant),
        enabledBorder: inputBorder(cs.outlineVariant),
        focusedBorder: inputBorder(cs.secondary, 2),
        errorBorder: inputBorder(cs.error),
        focusedErrorBorder: inputBorder(cs.error, 2),
        disabledBorder: inputBorder(cs.outlineVariant.withValues(alpha: 0.5)),
      ),

      // Web: bg-slate-200 rounded-lg shadow-xl.
      cardTheme: CardThemeData(
        color: cs.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),

      // Web mobile header: yellow, rounded-b-lg, slate-800 text.
      // No titleTextStyle on purpose: AppBar then uses textTheme.titleLarge
      // (20/600) in foregroundColor, and SliverAppBar.medium/.large keep
      // their larger EXPANDED title (a theme titleTextStyle would force the
      // same 20px on both the expanded and the collapsed title).
      appBarTheme: AppBarTheme(
        backgroundColor: barBackground,
        foregroundColor: barForeground,
        surfaceTintColor: Colors.transparent,
        elevation: 2,
        scrolledUnderElevation: 2,
        centerTitle: false,
        iconTheme: IconThemeData(color: barForeground),
        actionsIconTheme: IconThemeData(color: barForeground),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(AppRadius.md),
          ),
        ),
      ),

      // Read by PillNavBar: bar color + icon colors (green when selected,
      // no indicator, no labels).
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: navBackground,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? navSelectedColor
                : navIconColor,
            size: 20,
          ),
        ),
      ),

      // Drawer for secondary pages. Yellow in light mode, dark surface in
      // dark mode; content goes in Theme(data: AppTheme.drawerPanel(...)).
      drawerTheme: DrawerThemeData(
        backgroundColor: isDark ? cs.surface : lightDrawerColor,
        surfaceTintColor: Colors.transparent,
        scrimColor: cs.scrim.withValues(alpha: 0.4),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(
            right: Radius.circular(AppRadius.xl),
          ),
        ),
      ),

      // NavigationDrawer is only used as the drawer's layout (pinned header and
      // footer); its rows are ListTiles, so only the background matters.
      navigationDrawerTheme: NavigationDrawerThemeData(
        backgroundColor: isDark ? cs.surface : lightDrawerColor,
        surfaceTintColor: Colors.transparent,
      ),

      // Web badge: bg-amber-100 text-am ber-700 rounded-lg text-sm font-semibold.
      chipTheme: ChipThemeData(
        backgroundColor: cs.secondaryContainer,
        selectedColor: cs.primary,
        disabledColor: cs.secondaryContainer.withValues(alpha: 0.5),
        checkmarkColor: cs.onPrimary,
        // Selected chips sit on primary (yellow) -> need onPrimary text.
        labelStyle: text.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? cs.onPrimary
                : cs.onSecondaryContainer,
          ),
        ),
        iconTheme: IconThemeData(color: cs.onSecondaryContainer, size: 18),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),

      // Base snackbar; typed variants via context.showAppSnackBar().
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: cs.inverseSurface,
        contentTextStyle: text.bodyLarge?.copyWith(
          color: cs.onInverseSurface,
          fontWeight: FontWeight.w600,
        ),
        actionTextColor: cs.onInverseSurface,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),

      // Web modal: bg-slate-200 rounded-2xl shadow-2xl, backdrop slate-700/40,
      // title text-lg font-bold slate-800.
      dialogTheme: DialogThemeData(
        backgroundColor: cs.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        barrierColor: cs.scrim.withValues(alpha: 0.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        titleTextStyle: text.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: cs.onSurface,
        ),
        contentTextStyle: text.bodyLarge?.copyWith(color: cs.onSurface),
      ),
    );
  }
}
