import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class CustomPopupModal extends StatelessWidget {
  final Widget child;
  final VoidCallback onConfirm;
  final String confirmText;
  final Color? buttonType;

  const CustomPopupModal({
    super.key,
    required this.child,
    required this.onConfirm,
    required this.confirmText,
    this.buttonType = AppColors.primary,
  });

  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    required VoidCallback onConfirm,
    required String confirmText,
    Color? buttonType,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: true,
      builder: (context) => CustomPopupModal(
        onConfirm: onConfirm,
        confirmText: confirmText,
        buttonType: buttonType,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      child: Align(
        alignment: Alignment.center,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              child,
              const SizedBox(height: 20),
              SizedBox(
                width: 120,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonType ?? AppColors.mint,
                    foregroundColor: Colors.black,
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    shadowColor: Colors.black,
                  ),
                  onPressed: () {
                    onConfirm();
                  },
                  child: Text(confirmText),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
