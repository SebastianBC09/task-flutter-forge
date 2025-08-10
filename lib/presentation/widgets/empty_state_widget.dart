import 'package:flutter/cupertino.dart';
import '../../core/constants/app_constants.dart';
import 'ios_style_button.dart';

/// Widget para mostrar estado vacío
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionText,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionText;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.largeSpacing),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: CupertinoColors.systemGrey2),

            const SizedBox(height: AppConstants.largeSpacing),

            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: CupertinoColors.label,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: AppConstants.spacing),

            Text(
              message,
              style: const TextStyle(
                fontSize: 16,
                color: CupertinoColors.secondaryLabel,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),

            if (actionText != null && onAction != null) ...[
              const SizedBox(height: AppConstants.largeSpacing),
              IOSStyleButton(
                text: actionText!,
                onPressed: onAction,
                style: IOSButtonStyle.filled,
                icon: CupertinoIcons.add,
                fullWidth: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}


