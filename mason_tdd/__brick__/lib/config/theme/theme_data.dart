import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

// Theme
ThemeData get lightTheme => _buildTheme(AppColors.lightColorScheme);

ThemeData get darkTheme => _buildTheme(AppColors.darkColorScheme);

ThemeData _buildTheme(ColorScheme colorScheme) => ThemeData(
  useMaterial3: true,
  brightness: colorScheme.brightness,
  typography: Typography.material2025(colorScheme: colorScheme),
  colorScheme: colorScheme,
  textTheme: AppTextStyles.textTheme,
  primaryTextTheme: AppTextStyles.textTheme,

  // App Bar Theme
  appBarTheme: AppBarTheme(
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: true,
    backgroundColor: colorScheme.surface,
    foregroundColor: colorScheme.onSurface,
    surfaceTintColor: Colors.transparent,
    shadowColor: colorScheme.shadow,
    toolbarHeight: 56.h,
    leadingWidth: 80.w,
    titleSpacing: 0,
    titleTextStyle: AppTextStyles.titleLarge.copyWith(
      fontWeight: FontWeight.w600,
      color: colorScheme.onSurface,
    ),
    iconTheme: IconThemeData(color: colorScheme.onSurface, size: 24.r),
    actionsIconTheme: IconThemeData(color: colorScheme.onSurface, size: 24.r),
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: colorScheme.brightness == Brightness.light
          ? Brightness.dark
          : Brightness.light,
      statusBarBrightness: colorScheme.brightness, // For iOS
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness:
          colorScheme.brightness == Brightness.light
          ? Brightness.dark
          : Brightness.light,
      systemNavigationBarDividerColor: Colors.transparent,
    ),
  ),

  // Material 3 Expressive component variants.
  elevatedButtonTheme: const ElevatedButtonThemeData(
    variant: StyleVariant.material3Expressive,
  ),
  outlinedButtonTheme: const OutlinedButtonThemeData(
    variant: StyleVariant.material3Expressive,
  ),
  textButtonTheme: const TextButtonThemeData(
    variant: StyleVariant.material3Expressive,
  ),
  iconButtonTheme: const IconButtonThemeData(
    variant: StyleVariant.material3Expressive,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    variant: StyleVariant.material3Expressive,
  ),

  // Input Decoration Theme
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: colorScheme.surface,
    isDense: true,
    contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),

    // Border styles
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(color: colorScheme.outline, width: 1.w),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(color: colorScheme.outline, width: 1.w),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(color: colorScheme.primary, width: 2.w),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(color: colorScheme.error, width: 1.w),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(color: colorScheme.error, width: 2.w),
    ),
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.r),
      borderSide: BorderSide(
        color: colorScheme.outline.withValues(alpha: 0.38),
        width: 1.w,
      ),
    ),

    // Typography
    labelStyle: AppTextStyles.bodyMedium.copyWith(
      color: colorScheme.onSurfaceVariant,
    ),
    hintStyle: AppTextStyles.bodyMedium.copyWith(
      color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
    ),
    errorStyle: AppTextStyles.bodySmall.copyWith(color: colorScheme.error),
    helperStyle: AppTextStyles.bodySmall.copyWith(
      color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
    ),

    // Behavior
    floatingLabelBehavior: FloatingLabelBehavior.auto,
    alignLabelWithHint: true,
  ),

  // Bottom Navigation Bar Theme
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    type: BottomNavigationBarType.fixed,
    elevation: 8,
  ),

  // Divider Theme
  dividerTheme: DividerThemeData(thickness: 1.w, space: 1.h),
);
