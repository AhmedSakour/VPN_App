import 'package:vpn_app/core/app_export.dart';

class ForgetPasswordView extends ConsumerStatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  ForgotPasswordViewState createState() => ForgotPasswordViewState();
}

class ForgotPasswordViewState extends ConsumerState<ForgetPasswordView> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    ref.read(loginNotifierProvider.notifier).configDeepLink(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.green,
        elevation: 0,
        title: Text('Password change',
            style: AppStyles.regular20.copyWith(color: AppColors.white)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => NavigatorService.goBack(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer(
          builder: (context, ref, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(60.0, 30.0, 60.0, 30.0),
                  child: Text(
                    'Please input your email',
                    style: AppStyles.regular16,
                    textAlign: TextAlign.center,
                  ),
                ),
                Form(
                  key: _formKey,
                  child: CustomTextInput(
                    hintText: 'Email',
                    onChanged: (value) {
                      _emailController.text = value;
                    },
                  ),
                ),
                const SizedBox(height: 35),
                CustomPrimaryButton(
                  text: 'SEND',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ref
                          .read(loginNotifierProvider.notifier)
                          .requestResetPassword(_emailController.text.trim());

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Password reset email sent!"),
                        ),
                      );
                    }
                  },
                  backgroundColor: AppColors.green,
                  textColor: AppColors.white,
                  height: 56.h,
                  borderRadius: 16.h,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
