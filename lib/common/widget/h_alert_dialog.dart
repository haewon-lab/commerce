import 'package:flutter/material.dart';

enum AlertType { success, warning, info, error }

class HAlertDialog extends StatelessWidget {
  final AlertType type;
  final String title;
  final String message;
  final String confirmButtonText;
  final VoidCallback confirmPress;
  final String? cancelButtonText;
  final VoidCallback? cancelPress;

  const HAlertDialog({
    super.key,
    required this.type,
    required this.message,
    required this.title,
    required this.confirmButtonText,
    required this.confirmPress,
    this.cancelButtonText,
    this.cancelPress,
  });

  Color _getIconColor() {
    switch (type) {
      case AlertType.success:
        return Colors.green.shade400;
      case AlertType.warning:
        return Colors.amber.shade400;
      case AlertType.info:
        return Colors.blue.shade400;
      case AlertType.error:
        return Colors.red.shade400;
    }
  }

  Color _getIconColorBg() {
    switch (type) {
      case AlertType.success:
        return Colors.green.shade200;
      case AlertType.warning:
        return Colors.amber.shade200;
      case AlertType.info:
        return Colors.blue.shade200;
      case AlertType.error:
        return Colors.red.shade200;
    }
  }

  IconData _getIconData() {
    switch (type) {
      case AlertType.success:
        return Icons.check_outlined;
      case AlertType.warning:
        return Icons.warning_amber_rounded;
      case AlertType.info:
        return Icons.info_outline_rounded;
      case AlertType.error:
        return Icons.error_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      child: SizedBox(
        width: 400,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 아이콘
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _getIconColorBg().withValues(alpha: 0.1),
                        ),
                      ),
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _getIconColor().withValues(alpha: 0.1),
                        ),
                        child: Icon(_getIconData(), color: _getIconColor(), size: 20),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),

                  // 제목
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // 메시지
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    maxLines: 5,
                    style: const TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                  const SizedBox(height: 24),

                  // 버튼들
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // primary 버튼
                      Expanded(
                        child: ElevatedButton(
                          onPressed: confirmPress,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: Text(confirmButtonText),
                        ),
                      ),
                      if (cancelPress != null) ...[
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: cancelPress,
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.black12),
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            child: Text(
                              cancelButtonText!,
                              style: const TextStyle(color: Colors.black87),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              )
            ),
          ],
        )
      ),
    );
  }
}
