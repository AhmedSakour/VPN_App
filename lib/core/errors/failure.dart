import 'dart:async';

import 'package:vpn_app/core/app_export.dart';

class Failure {
  final String message;

  Failure({required this.message});

  factory Failure.fromException(dynamic error) {
    if (error is AuthException) {
      if (error.message.toLowerCase().contains('network') ||
          error.message.toLowerCase().contains('internet') ||
          error.message.toLowerCase().contains('socket')) {
        return Failure(
          message:
              "No internet connection. Please check your network and try again.",
        );
      } else {
        return Failure(
          message: "Authentication failed. Please check your credentials.",
        );
      }
    } else if (error is PostgrestException) {
      return Failure(
        message: "Something went wrong with the database request.",
      );
    } else if (error is SocketException) {
      return Failure(
        message:
            "No internet connection. Please check your network and try again.",
      );
    } else if (error is TimeoutException) {
      return Failure(
        message: "The connection has timed out. Please try again later.",
      );
    } else if (error is FormatException) {
      return Failure(
        message: "Received invalid data. Please contact support.",
      );
    } else {
      return Failure(
        message: "An unexpected error occurred",
      );
    }
  }

  @override
  String toString() => message;
}
