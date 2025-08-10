import 'package:flutter/cupertino.dart';
import '../../core/constants/app_constants.dart';

/// Estilo del botón iOS
enum IOSButtonStyle { filled, tinted, plain }

/// Tamaño del botón iOS
enum IOSButtonSize { small, medium, large }

/// Botón con estilo iOS personalizado
class IOSStyleButton extends StatelessWidget {
  const IOSStyleButton({
    super.key,
    required this.text,
    this.onPressed,
    this.style = IOSButtonStyle.filled,
    this.size = IOSButtonSize.medium,
    this.color = CupertinoColors.systemBlue,
    this.isLoading = false,
    this.icon,
    this.fullWidth = true,
  });

  final String text;
  final VoidCallback? onPressed;
  final IOSButtonStyle style;
  final IOSButtonSize size;
  final Color color;
  final bool isLoading;
  final IconData? icon;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;

    Widget child = isLoading
        ? const CupertinoActivityIndicator(color: CupertinoColors.white)
        : Row(
            mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: _getIconSize(),
                  color: _getTextColor(context, isEnabled),
                ),
                SizedBox(width: _getSpacing()),
              ],
              Text(
                text,
                style: TextStyle(
                  fontSize: _getFontSize(),
                  fontWeight: _getFontWeight(),
                  color: _getTextColor(context, isEnabled),
                ),
              ),
            ],
          );

    return CupertinoButton(
      onPressed: isEnabled ? onPressed : null,
      padding: EdgeInsets.symmetric(
        horizontal: _getHorizontalPadding(),
        vertical: _getVerticalPadding(),
      ),
      color: _getBackgroundColor(context, isEnabled),
      borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      child: child,
    );
  }

  double _getFontSize() {
    return switch (size) {
      IOSButtonSize.small => 14,
      IOSButtonSize.medium => 16,
      IOSButtonSize.large => 18,
    };
  }

  FontWeight _getFontWeight() {
    return switch (style) {
      IOSButtonStyle.filled => FontWeight.w600,
      IOSButtonStyle.tinted => FontWeight.w500,
      IOSButtonStyle.plain => FontWeight.w400,
    };
  }

  double _getIconSize() {
    return switch (size) {
      IOSButtonSize.small => 16,
      IOSButtonSize.medium => 18,
      IOSButtonSize.large => 20,
    };
  }

  double _getSpacing() {
    return switch (size) {
      IOSButtonSize.small => 4,
      IOSButtonSize.medium => 6,
      IOSButtonSize.large => 8,
    };
  }

  double _getHorizontalPadding() {
    return switch (size) {
      IOSButtonSize.small => 12,
      IOSButtonSize.medium => 16,
      IOSButtonSize.large => 20,
    };
  }

  double _getVerticalPadding() {
    return switch (size) {
      IOSButtonSize.small => 8,
      IOSButtonSize.medium => 12,
      IOSButtonSize.large => 16,
    };
  }

  Color? _getBackgroundColor(BuildContext context, bool isEnabled) {
    if (!isEnabled) {
      return switch (style) {
        IOSButtonStyle.filled => CupertinoColors.systemGrey4,
        IOSButtonStyle.tinted => color.withValues(alpha: 0.1),
        IOSButtonStyle.plain => null,
      };
    }

    return switch (style) {
      IOSButtonStyle.filled => color,
      IOSButtonStyle.tinted => color.withValues(alpha: 0.15),
      IOSButtonStyle.plain => null,
    };
  }

  Color _getTextColor(BuildContext context, bool isEnabled) {
    if (!isEnabled) {
      return switch (style) {
        IOSButtonStyle.filled => CupertinoColors.systemGrey,
        IOSButtonStyle.tinted => CupertinoColors.systemGrey,
        IOSButtonStyle.plain => CupertinoColors.systemGrey,
      };
    }

    return switch (style) {
      IOSButtonStyle.filled => CupertinoColors.white,
      IOSButtonStyle.tinted => color,
      IOSButtonStyle.plain => color,
    };
  }
}
