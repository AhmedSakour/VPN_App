import 'package:vpn_app/core/app_export.dart';
import 'package:vpn_app/manager/sign_up_notifier/sign_up_notifier.dart';

class SignUpView extends ConsumerStatefulWidget {
  const SignUpView({super.key});

  @override
  SignUpViewState createState() => SignUpViewState();
}

class SignUpViewState extends ConsumerState<SignUpView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 38.h),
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
                              'Welcome',
                              style: AppStyles.bold24,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 38.h),
                      Consumer(
                        builder: (context, ref, _) {
                          return Container(
                            width: double.maxFinite,
                            constraints: BoxConstraints(maxWidth: 296.h),
                            child: Column(
                              children: [
                                CustomTextInput(
                                  hintText: 'User Name',
                                  onChanged: (value) {
                                    ref
                                        .read(signNotifierProvider.notifier)
                                        .updateUsername(value);
                                  },
                                ),
                                SizedBox(height: 16.h),
                                CustomTextInput(
                                  hintText: 'Email',
                                  onChanged: (value) {
                                    ref
                                        .read(signNotifierProvider.notifier)
                                        .updateEmail(value.trim());
                                  },
                                ),
                                SizedBox(height: 16.h),
                                CustomTextInput(
                                  hintText: 'Password',
                                  onChanged: (value) {
                                    ref
                                        .read(signNotifierProvider.notifier)
                                        .updatePassword(value);
                                  },
                                ),
                                SizedBox(height: 24.h),
                                CustomPrimaryButton(
                                  text: 'sign up',
                                  isLoading:
                                      ref.watch(signNotifierProvider).isLoading,
                                  onPressed: () async {
                                    await ref
                                        .read(signNotifierProvider.notifier)
                                        .signUp();

                                    if (!context.mounted) return;

                                    final state =
                                        ref.read(signNotifierProvider);

                                    if (state.isSignUpSuccess) {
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
                      SizedBox(height: 38.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Already have an account?',
                              style: AppStyles.regular14),
                          SizedBox(width: 4.h),
                          GestureDetector(
                            onTap: () {
                              NavigatorService.pushNamed(AppRoutes.loginView);
                            },
                            child: Text(
                              'Sign in',
                              style: AppStyles.medium14,
                            ),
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
