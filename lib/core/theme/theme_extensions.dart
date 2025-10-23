// core/theme/theme_extensions.dart
import 'package:flutter/material.dart';

import 'app_theme.dart';

extension ThemeExtensions on BuildContext {
  // Быстрый доступ к цветам
  Color get primaryBlue => AppTheme.primaryBlue;
  Color get primaryDarkBlue => AppTheme.primaryDarkBlue;
  Color get accentBlue => AppTheme.accentBlue;
  Color get deepBlue => AppTheme.deepBlue;
  Color get snowWhite => AppTheme.snowWhite;
  Color get iceBlue => AppTheme.iceBlue;
  Color get winterGray => AppTheme.winterGray;

  // Быстрый доступ к градиентам
  LinearGradient get mainGradient => AppTheme.mainGradient;
  LinearGradient get buttonGradient => AppTheme.buttonGradient;
  LinearGradient get cardGradient => AppTheme.cardGradient;

  // Быстрый доступ к декорациям
  BoxDecoration get selectedTimeSlotDecoration =>
      AppTheme.selectedTimeSlotDecoration;
  BoxDecoration get availableTimeSlotDecoration =>
      AppTheme.availableTimeSlotDecoration;
  BoxDecoration get instructorCardDecoration =>
      AppTheme.instructorCardDecoration;
  BoxDecoration get qrCodeContainerDecoration =>
      AppTheme.qrCodeContainerDecoration;

  // Быстрый доступ к текстовым стилям
  TextStyle get priceTextStyle => AppTheme.priceTextStyle;
  TextStyle get durationTextStyle => AppTheme.durationTextStyle;
  TextStyle get instructorNameTextStyle => AppTheme.instructorNameTextStyle;
  TextStyle get instructorTypeTextStyle => AppTheme.instructorTypeTextStyle;
  TextStyle get serviceTitleTextStyle => AppTheme.serviceTitleTextStyle;
  TextStyle get serviceDescriptionTextStyle =>
      AppTheme.serviceDescriptionTextStyle;

  // Методы для цветов с прозрачностью
  Color primaryBlueWithOpacity(double opacity) =>
      AppTheme.primaryBlueWithOpacity(opacity);

  Color primaryDarkBlueWithOpacity(double opacity) =>
      AppTheme.primaryDarkBlueWithOpacity(opacity);
}