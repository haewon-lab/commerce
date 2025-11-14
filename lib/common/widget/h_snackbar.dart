import 'package:flutter/material.dart';

class HSnackBar {
  static OverlayEntry? _overlayEntry;

  static final HSnackBar instance = HSnackBar._privateConstructor();
  HSnackBar._privateConstructor();

  static HSnackBar ready() {
    return instance;
  }

  static void show(BuildContext context, {
    required String message,
    String buttonText = "확인",
    VoidCallback? onPressed
  }) {
    _overlayEntry = OverlayEntry(
      builder: (context) => _SnackBarWidget(onInit: (_) {
      },
        message: message,
        duration: Duration(seconds: 2),
        buttonText: buttonText,
        onPress: onPressed,
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  static void dismiss() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}

class _SnackBarWidget extends StatefulWidget {
  final void Function(_SnackBarWidgetState) onInit;

  final String message;
  final Duration duration;
  final String? buttonText;
  final VoidCallback? onPress;

  const _SnackBarWidget({required this.onInit, required this.message, required this.duration, this.buttonText, this.onPress});

  @override
  State<_SnackBarWidget> createState() => _SnackBarWidgetState();
}

class _SnackBarWidgetState extends State<_SnackBarWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  bool _isStartClose = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300)
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    _controller.forward();

    Future.delayed(widget.duration, () {
      if (!_isStartClose) {
        _close();
      }
    },);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _close() {
    _isStartClose = true;
    if (!_controller.isDismissed) {
      _controller.reverse().then((_) {
        HSnackBar.dismiss();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 10,
      left: 20,
      right: 20,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 15),
            decoration: BoxDecoration(
              color: Color(0xff828282),
              borderRadius: BorderRadius.circular(5),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)]
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Text(
                    widget.message,
                    style: const TextStyle(color: Colors.white),
                  )
                ),
                if (widget.onPress != null)
                GestureDetector(
                  child: Text(
                    widget.buttonText!,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                  onTap: () {
                    widget.onPress?.call();
                    _close();
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}