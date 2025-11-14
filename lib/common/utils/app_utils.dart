
import 'package:commerce/common/widget/h_alert_dialog.dart';
import 'package:flutter/material.dart';

class AppUtils {
  static Future<void> showAlert(
    BuildContext context,
    AlertType type,
    String message,
    {
      String title = "알림",
      String confirmText = "확인",
      Function? onConfirmPress,
      String cancelText = "취소",
      Function? onCancelPress
    }
  ) async {
    showDialog(
      context: context,
      builder: (context) {
        if (onCancelPress == null) {
          return HAlertDialog(
            type: type,
            title: title,
            message: message,
            confirmButtonText: confirmText,
            confirmPress: () {
              Navigator.of(context).pop();
              onConfirmPress?.call();
            },
          );
        } else {
          return HAlertDialog(
            type: type,
            title: title,
            message: message,
            confirmButtonText: confirmText,
            confirmPress: () {
              Navigator.of(context).pop();
              onConfirmPress?.call();
            },
            cancelButtonText: cancelText,
            cancelPress: () {
              Navigator.of(context).pop();
              onCancelPress.call();
            },
          );
        }
      },
    );
  }
}