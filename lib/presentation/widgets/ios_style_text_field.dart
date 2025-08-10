import 'package:flutter/cupertino.dart';
import '../../core/constants/app_constants.dart';

/// Campo de texto con estilo iOS personalizado
class IOSStyleTextField extends StatelessWidget {
  const IOSStyleTextField({
    super.key,
    this.controller,
    this.placeholder,
    this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.onSubmitted,
    this.textCapitalization = TextCapitalization.none,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.done,
    this.maxLines = 1,
    this.maxLength,
    this.errorText,
    this.enabled = true,
    this.autofocus = false,
    this.obscureText = false,
  });

  final TextEditingController? controller;
  final String? placeholder;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextCapitalization textCapitalization;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final int maxLines;
  final int? maxLength;
  final String? errorText;
  final bool enabled;
  final bool autofocus;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: enabled
                ? CupertinoColors.tertiarySystemGroupedBackground
                : CupertinoColors.systemGrey6,
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            border: errorText != null
                ? Border.all(color: CupertinoColors.systemRed, width: 1)
                : null,
          ),
          child: Row(
            children: [
              if (prefixIcon != null) ...[
                Padding(
                  padding: const EdgeInsets.only(left: AppConstants.spacing),
                  child: Icon(
                    prefixIcon,
                    color: enabled
                        ? CupertinoColors.secondaryLabel
                        : CupertinoColors.systemGrey,
                    size: 20,
                  ),
                ),
                const SizedBox(width: AppConstants.smallSpacing),
              ],

              Expanded(
                child: CupertinoTextField(
                  controller: controller,
                  placeholder: placeholder,
                  onChanged: onChanged,
                  onSubmitted: onSubmitted,
                  textCapitalization: textCapitalization,
                  keyboardType: keyboardType,
                  textInputAction: textInputAction,
                  maxLines: maxLines,
                  maxLength: maxLength,
                  enabled: enabled,
                  autofocus: autofocus,
                  obscureText: obscureText,
                  decoration: BoxDecoration(color: CupertinoColors.transparent),
                  padding: EdgeInsets.symmetric(
                    horizontal: prefixIcon != null ? 0 : AppConstants.spacing,
                    vertical: AppConstants.spacing,
                  ),
                  style: TextStyle(
                    fontSize: 16,
                    color: enabled
                        ? CupertinoColors.label
                        : CupertinoColors.systemGrey,
                  ),
                  placeholderStyle: const TextStyle(
                    fontSize: 16,
                    color: CupertinoColors.placeholderText,
                  ),
                ),
              ),

              if (suffixIcon != null) ...[
                const SizedBox(width: AppConstants.smallSpacing),
                Padding(
                  padding: const EdgeInsets.only(right: AppConstants.spacing),
                  child: suffixIcon,
                ),
              ],
            ],
          ),
        ),

        // Mostrar error si existe
        if (errorText != null) ...[
          const SizedBox(height: AppConstants.smallSpacing),
          Padding(
            padding: const EdgeInsets.only(left: AppConstants.smallSpacing),
            child: Text(
              errorText!,
              style: const TextStyle(
                color: CupertinoColors.systemRed,
                fontSize: 12,
              ),
            ),
          ),
        ],

        // Mostrar contador de caracteres si hay límite
        if (maxLength != null && controller != null) ...[
          const SizedBox(height: AppConstants.smallSpacing),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '${controller!.text.length}/$maxLength',
              style: TextStyle(
                color: controller!.text.length > maxLength!
                    ? CupertinoColors.systemRed
                    : CupertinoColors.secondaryLabel,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ],
    );
  }
}


