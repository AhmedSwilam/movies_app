part of 'constants.dart';

final ThemeData kDefaultThemeData = ThemeData(
  useMaterial3: true,
  fontFamily: kAppFontFamily,
  scaffoldBackgroundColor: AppColors.antiFlashWhite,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    secondary: AppColors.secondary,
  ),
  appBarTheme: _appBarTheme(),
  inputDecorationTheme: _inputDecorationTheme(),
  elevatedButtonTheme: _elevatedButtonThemeData(),
  outlinedButtonTheme: _outlinedButtonThemeData(),
  bottomSheetTheme: _bottomSheetThemeData(),
  bottomNavigationBarTheme: _bottomNavigationBarThemeData(),
);

AppBarTheme _appBarTheme() {
  return AppBarTheme(
    backgroundColor: AppColors.primary,
    iconTheme: IconThemeData(color: Colors.white),
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: AppColors.primary,
      statusBarIconBrightness: Brightness.light, // For Android (light icons)
      statusBarBrightness: Brightness.dark, // For iOS (light icons)
    ),
  );
}

InputDecorationTheme _inputDecorationTheme() {
  return InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4.0),
      borderSide: BorderSide(
        color: AppColors.quickSilver.withValues(alpha: 0.5),
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4.0),
      borderSide: BorderSide(
        color: AppColors.quickSilver.withValues(alpha: 0.5),
      ),
    ),
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4.0),
      borderSide: BorderSide(
        color: AppColors.quickSilver.withValues(alpha: 0.5),
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4.0),
      borderSide: BorderSide(color: AppColors.secondary),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4.0),
      borderSide: BorderSide(color: AppColors.fireOpal),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4.0),
      borderSide: BorderSide(color: AppColors.fireOpal),
    ),
  );
}

ElevatedButtonThemeData _elevatedButtonThemeData() {
  return ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.all(12.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),
      minimumSize: const Size(double.maxFinite, 0),
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      textStyle: AppTextStyles.size18White,
    ),
  );
}

OutlinedButtonThemeData _outlinedButtonThemeData() {
  return OutlinedButtonThemeData(
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.all(12.0),
      side: BorderSide(color: AppColors.primary),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),
      minimumSize: const Size(double.maxFinite, 0),
      foregroundColor: AppColors.primary,
      textStyle: AppTextStyles.size18Primary,
    ),
  );
}

BottomSheetThemeData _bottomSheetThemeData() {
  return BottomSheetThemeData(
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
    ),
  );
}

BottomNavigationBarThemeData _bottomNavigationBarThemeData() {
  return BottomNavigationBarThemeData(
    type: BottomNavigationBarType.fixed,
    backgroundColor: Colors.white,
    selectedLabelStyle: AppTextStyles.size18Primary,
    unselectedLabelStyle: AppTextStyles.size18DavyGrey,
  );
}

final kPinInputTheme = PinTheme(
  width: 48.0,
  height: 48.0,
  decoration: BoxDecoration(
    border: Border.all(color: AppColors.quickSilver.withValues(alpha: 0.5)),
    borderRadius: BorderRadius.circular(8.0),
    color: Colors.white,
  ),
);
