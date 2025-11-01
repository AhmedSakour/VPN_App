import 'package:vpn_app/core/app_export.dart';

class LoginView extends ConsumerStatefulWidget {
  const LoginView({super.key});

  @override
  LoginViewState createState() => LoginViewState();
}

class LoginViewState extends ConsumerState<LoginView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.only(top: 20.h),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                          height: 76.h,
                          width: 56.h,
                          child: Image.asset(
                            ImageConstant.vpnLogo,
                            height: 76.h,
                            width: 56.h,
                            fit: BoxFit.contain,
                          )),
                      SizedBox(height: 32.h),
                      SizedBox(
                        width: double.maxFinite,
                        child: Column(
                          children: [
                            Text(
                              'hello again!',
                              style: AppStyles.bold24,
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              'wellcome back you\'ve\nbeen missed!',
                              textAlign: TextAlign.center,
                              style: AppStyles.regular16,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 48.h),
                      Consumer(
                        builder: (context, ref, _) {
                          return Container(
                            width: double.maxFinite,
                            constraints: BoxConstraints(maxWidth: 296.h),
                            child: Column(
                              children: [
                                CustomTextInput(
                                  hintText: 'Email',
                                  onChanged: (value) {
                                    ref
                                        .read(loginNotifierProvider.notifier)
                                        .updateEmail(value.trim());
                                  },
                                ),
                                SizedBox(height: 16.h),
                                CustomTextInput(
                                  hintText: 'Password',
                                  onChanged: (value) {
                                    ref
                                        .read(loginNotifierProvider.notifier)
                                        .updatePassword(value);
                                  },
                                ),
                                SizedBox(height: 16.h),
                                Container(
                                  width: double.maxFinite,
                                  alignment: Alignment.centerLeft,
                                  child: GestureDetector(
                                    onTap: () {
                                      NavigatorService.pushNamed(
                                          AppRoutes.forgetPassword);
                                    },
                                    child: Text(
                                      'forget your password?',
                                      style: AppStyles.regular14
                                          .copyWith(color: AppColors.green),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 24.h),
                                CustomPrimaryButton(
                                  isLoading: ref
                                      .watch(loginNotifierProvider)
                                      .isLoading,
                                  text: 'log in',
                                  onPressed: () async {
                                    await ref
                                        .read(loginNotifierProvider.notifier)
                                        .signIn();

                                    if (!context.mounted) return;

                                    final state =
                                        ref.read(loginNotifierProvider);

                                    if (state.isLoginSuccess) {
                                      await VpnNotifier
                                          .fetchAndStoreVpnServers();
                                      NavigatorService.pushNamed(
                                          AppRoutes.vpnView);
                                    } else {
                                      CustomSnackBar.show(
                                        context,
                                        message: state.errorMessage ??
                                            'Something went wrong',
                                      );
                                    }
                                  },
                                  backgroundColor: AppColors.green,
                                  textColor: AppColors.white,
                                  height: 56.h,
                                  borderRadius: 16.h,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 32.h),
                      Container(
                        width: double.maxFinite,
                        constraints: BoxConstraints(maxWidth: 296.h),
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 1.h,
                                color: AppColors.black,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.h),
                              child: Text(
                                'OR',
                                style: AppStyles.medium12,
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 1.h,
                                color: AppColors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 32.h),
                      Container(
                        width: double.maxFinite,
                        constraints: BoxConstraints(maxWidth: 296.h),
                        child: ElevatedButton(
                          onPressed: () {
                            ref
                                .read(loginNotifierProvider.notifier)
                                .signInWithGoogle();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.greyCustom,
                            foregroundColor: AppColors.white,
                            minimumSize: Size(double.infinity, 56.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.h),
                            ),
                            elevation: 0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                ImageConstant.googleLogo,
                                height: 20.h,
                                width: 20.h,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(width: 8.h),
                              Text(
                                'Sign in with google',
                                style: AppStyles.medium14
                                    .copyWith(color: AppColors.black),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 38.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'don\'t have an account?',
                            style: AppStyles.regular14,
                          ),
                          SizedBox(width: 4.h),
                          GestureDetector(
                            onTap: () {
                              NavigatorService.pushNamed(AppRoutes.signUpView);
                            },
                            child: Text('Sign up', style: AppStyles.medium14),
                          ),
                        ],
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
