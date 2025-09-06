part of 'constants.dart';

const String kAppFontFamily = 'InstrumentSans';

const TextStyle _baseTextStyle = TextStyle(fontFamily: kAppFontFamily);

class AppTextStyles {
  AppTextStyles._();

  static final size12Primary = _baseTextStyle.copyWith(
    fontSize: 12,
    color: AppColors.primary,
  );

  static final size16W700Primary = _baseTextStyle.copyWith(
    fontSize: 16,
    color: AppColors.primary,
    fontWeight: FontWeight.w700,
  );

  static final size16PrimaryUnderline = _baseTextStyle.copyWith(
    fontSize: 16,
    color: AppColors.primary,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.primary,
  );

  static final size18Primary = _baseTextStyle.copyWith(
    fontSize: 18,
    color: AppColors.primary,
  );

  static final size20W700Primary = _baseTextStyle.copyWith(
    fontSize: 20,
    color: AppColors.primary,
    fontWeight: FontWeight.w700,
  );

  static final size18DavyGrey = _baseTextStyle.copyWith(
    fontSize: 18,
    color: AppColors.davyGrey,
  );

  static final licorice = _baseTextStyle.copyWith(color: AppColors.licorice);

  static final size18White = _baseTextStyle.copyWith(
    fontSize: 18,
    color: Colors.white,
  );

  static final size18W500White = _baseTextStyle.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );

  static final w500White = _baseTextStyle.copyWith(
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );

  static final s13Black = _baseTextStyle.copyWith(
    fontSize: 13,
    color: Colors.black,
  );

  static final black = _baseTextStyle.copyWith(color: Colors.black);

  static final s16Black = _baseTextStyle.copyWith(
    fontSize: 16,
    color: Colors.black,
  );

  static final w700Black = _baseTextStyle.copyWith(
    color: Colors.black,
    fontWeight: FontWeight.w700,
  );

  static final s20W700Black = _baseTextStyle.copyWith(
    fontSize: 20,
    color: Colors.black,
    fontWeight: FontWeight.w700,
  );

  static final w700BlackUnderlined = _baseTextStyle.copyWith(
    color: Colors.black,
    fontWeight: FontWeight.w700,
    decoration: TextDecoration.underline,
    decorationColor: Colors.black,
  );

  static final s28W700DarkCharcoal = _baseTextStyle.copyWith(
    color: AppColors.darkCharcoal,
    fontSize: 28,
    fontWeight: FontWeight.w700,
  );

  static final s20DarkCharcoal = _baseTextStyle.copyWith(
    color: AppColors.darkCharcoal,
    fontSize: 20,
  );

  static final s20W700DarkCharcoal = _baseTextStyle.copyWith(
    color: AppColors.darkCharcoal,
    fontSize: 20,
    fontWeight: FontWeight.w700,
  );
}
