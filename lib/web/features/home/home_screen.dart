import 'package:commerce/common/utils/app_utils.dart';
import 'package:commerce/common/widget/h_alert_dialog.dart';
import 'package:commerce/common/widget/h_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  static const path = '/main_web/home_web';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            TextButton(
              onPressed: () {
                AppUtils.showAlert(context, AlertType.info, "테스트");
              },
              child: Text("alert dialog")
            ),
            SizedBox(height: 10,),
            TextButton(
              onPressed: () {
                HSnackBar.show(context, message: "테스트");
              },
              child: Text("snack bar")
            )
          ],
        ),
      ),
    );
  }
}