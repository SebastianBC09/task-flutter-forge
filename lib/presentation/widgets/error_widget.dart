import 'package:flutter/cupertino.dart';
import '../../core/constants/app_constants.dart';
import 'ios_style_button.dart';

/// Widget para mostrar errores
class ErrorDisplayWidget extends StatelessWidget {
  const ErrorDisplayWidget({
    super.key,
    required this.message,
    this.onRetry,
    this.onDismiss,
  });

  final String message;
  final VoidCallback? onRetry;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.largeSpacing),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              CupertinoIcons.exclamationmark_triangle_fill,
              size: 80,
              color: CupertinoColors.systemRed,
            ),

            const SizedBox(height: AppConstants.largeSpacing),

            const Text(
              'Oops, algo salió mal',
              style: TextStyle(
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

            const SizedBox(height: AppConstants.largeSpacing),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (onDismiss != null) ...[
                  IOSStyleButton(
                    text: 'Cerrar',
                    onPressed: onDismiss,
                    style: IOSButtonStyle.tinted,
                    fullWidth: false,
                  ),
                  if (onRetry != null)
                    const SizedBox(width: AppConstants.spacing),
                ],

                if (onRetry != null)
                  IOSStyleButton(
                    text: 'Reintentar',
                    onPressed: onRetry,
                    style: IOSButtonStyle.filled,
                    icon: CupertinoIcons.refresh,
                    fullWidth: false,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


