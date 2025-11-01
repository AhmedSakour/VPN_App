import '../app_export.dart';

abstract class AppStyles {
  static TextStyle bold24 = TextStyle(
    fontSize: 24.fSize,
    fontWeight: FontWeight.bold,
    color: AppColors.black,
  );

  static TextStyle regular20 = TextStyle(
    fontSize: 20.fSize,
    fontWeight: FontWeight.w400,
  );

  static TextStyle regular16 = TextStyle(
    fontSize: 16.fSize,
    color: AppColors.black,
  );

  static TextStyle regular14 = TextStyle(
    fontSize: 14.fSize,
    color: AppColors.black,
  );

  static TextStyle medium14 = TextStyle(
    fontSize: 14.fSize,
    fontWeight: FontWeight.w500,
    color: AppColors.green,
  );

  static TextStyle get medium12 => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w500,
        color: AppColors.black,
      );
}
