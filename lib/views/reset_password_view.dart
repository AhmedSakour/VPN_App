import 'package:vpn_app/core/app_export.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ResetPasswordScreenState createState() => ResetPasswordScreenState();
}

class ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<LoginState>(loginNotifierProvider, (previous, next) {
      if (next.isResetPasswordSuccess) {
        Navigator.pushReplacementNamed(context, AppRoutes.loginView);
      }
    });
    return Scaffold(
      appBar: AppBar(
        title: Text('Reset Password', style: AppStyles.regular20),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextInput(
              controller: passwordController,
              hintText: 'Add New Password',
              onChanged: (value) {},
            ),
            const SizedBox(
              height: 30,
            ),
            Consumer(
              builder: (context, ref, child) {
                return CustomPrimaryButton(
                  text: 'Reset Password',
                  onPressed: () {
                    ref
                        .read(loginNotifierProvider.notifier)
                        .resetPassword(passwordController.text.trim());
                  },
                  backgroundColor: AppColors.green,
                  textColor: AppColors.white,
                  height: 56.h,
                  borderRadius: 16.h,
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
