import 'package:vpn_app/core/app_export.dart';

class OnboardingView extends ConsumerWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 16.h),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  width: double.maxFinite,
                  constraints: BoxConstraints(maxWidth: 343.h),
                  margin: EdgeInsets.symmetric(horizontal: 16.h),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        ImageConstant.imgIllustration,
                        height: 328.h,
                        width: 300.h,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: 40.h),
                      Container(
                        constraints: BoxConstraints(maxWidth: 200.h),
                        child: Text(
                          'Secure Browsing With No Limits',
                          textAlign: TextAlign.center,
                          style: AppStyles.bold24,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Container(
                        constraints: BoxConstraints(maxWidth: 268.h),
                        child: Text(
                          'with Our encrypted VPN tunnel, your data stay safe, even over public or untrusted Internet connections.',
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: AppStyles.regular16,
                        ),
                      ),
                      SizedBox(height: 32.h),
                      Container(
                        constraints: BoxConstraints(maxWidth: 296.h),
                        child: CustomPrimaryButton(
                          backgroundColor: AppColors.green,
                          text: 'create an account',
                          textColor: AppColors.white,
                          onPressed: () {
                            NavigatorService.pushNamed(AppRoutes.signUpView);
                          },
                        ),
                      ),
                      SizedBox(height: 24.h),
                      Container(
                        constraints: BoxConstraints(maxWidth: 296.h),
                        child: CustomPrimaryButton(
                          backgroundColor: AppColors.transparentCustom,
                          text: 'SIGN IN',
                          textColor: AppColors.green,
                          onPressed: () {
                            NavigatorService.pushNamed(AppRoutes.loginView);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
