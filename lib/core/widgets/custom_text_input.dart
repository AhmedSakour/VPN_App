import '../app_export.dart';

class CustomTextInput extends StatelessWidget {
  const CustomTextInput({
    super.key,
    this.hintText,
    this.controller,
    this.validator,
    this.enabled,
    this.onChanged,
  });

  final String? hintText;

  final TextEditingController? controller;

  final String? Function(String?)? validator;

  final bool? enabled;

  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56.h,
      child: TextFormField(
        controller: controller,
        validator: validator,
        enabled: enabled ?? true,
        onChanged: onChanged,
        style: AppStyles.regular14,
        decoration: InputDecoration(
          hintText: hintText ?? "User Name",
          hintStyle: AppStyles.regular14,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.h,
            vertical: 19.h,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.h),
            borderSide: BorderSide(
              color: AppColors.green,
              width: 1,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.h),
            borderSide: BorderSide(
              color: AppColors.green,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.h),
            borderSide: BorderSide(
              color: AppColors.green,
              width: 2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.h),
            borderSide: BorderSide(
              color: AppColors.red,
              width: 1,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.h),
            borderSide: BorderSide(
              color: AppColors.green,
              width: 2,
            ),
          ),
          filled: false,
        ),
      ),
    );
  }
}
