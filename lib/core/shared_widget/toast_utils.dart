import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';

class ToastUtils {
  /// Private generic method to show toast
  static void _showToast({
    required String message,
    required Color backgroundColor,
    Color textColor = Colors.white,
    ToastGravity gravity = ToastGravity.BOTTOM,
    int timeInSecForIosWeb = 2,
    Toast toastLength = Toast.LENGTH_SHORT,
  }) {
    Fluttertoast.showToast(
      msg: message,
      fontSize: 16,
      backgroundColor: backgroundColor,
      textColor: textColor,
      timeInSecForIosWeb: timeInSecForIosWeb,
      toastLength: toastLength,
      gravity: gravity,
      webShowClose: true,
    );
  }

  /// ✅ Success Toast
  static void showSuccess({
    required String message,
    ToastGravity gravity = ToastGravity.BOTTOM,
  }) {
    _showToast(
      message: message,
      backgroundColor: Colors.green,
      gravity: gravity,
    );
  }

  /// ❌ Failure Toast
  static void showFailure({
    required String message,
    ToastGravity gravity = ToastGravity.BOTTOM,
  }) {
    _showToast(
      message: message,
      backgroundColor: Colors.red,
      gravity: gravity,
    );
  }

  /// ⚠️ Warning Toast
  static void showWarning({required String message}) {
    _showToast(
      message: message,
      backgroundColor: Colors.orange,
    );
  }

  static void showInfo({
    required String message,
    ToastGravity gravity = ToastGravity.BOTTOM,
  }) {
    _showToast(
      message: message,
      backgroundColor: Colors.orange,
      textColor: Colors.black12,
      gravity: gravity,
    );
  }
}