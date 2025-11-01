import 'package:flutter/material.dart';
import 'package:vpn_app/views/forget_password_view.dart';
import 'package:vpn_app/views/login_view.dart';
import 'package:vpn_app/views/onboarding_view.dart';
import 'package:vpn_app/views/reset_password_view.dart';
import 'package:vpn_app/views/sign_up_view.dart';
import 'package:vpn_app/views/vpn_view.dart';

class AppRoutes {
  static const String onboardingView = '/vpn_onboarding_screen';
  static const String loginView = '/login_screen';
  static const String signUpView = '/signUpView';
  static const String appNavigationScreen = '/app_navigation_screen';
  static const String forgetPassword = '/forgetPassword';
  static const String resetPassword = '/resetPassword';
  static const String vpnView = '/vpnView';
  static const String initialRoute = '/';

  static Map<String, WidgetBuilder> get routes => {
        onboardingView: (context) => const OnboardingView(),
        signUpView: (context) => const SignUpView(),
        loginView: (context) => const LoginView(),
        initialRoute: (context) => const OnboardingView(),
        forgetPassword: (context) => const ForgetPasswordView(),
        resetPassword: (context) => const ResetPasswordScreen(),
        vpnView: (context) => const VpnView(),
      };
}
