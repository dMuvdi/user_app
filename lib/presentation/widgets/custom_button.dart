import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
    this.variant = ButtonVariant.primary,
    this.size = ButtonSize.medium,
    this.icon,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isEnabled;
  final ButtonVariant variant;
  final ButtonSize size;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    Color backgroundColor;
    Color foregroundColor;
    Color? borderColor;

    switch (variant) {
      case ButtonVariant.primary:
        backgroundColor =
            isEnabled
                ? colorScheme.primary
                : colorScheme.surfaceContainerHighest;
        foregroundColor =
            isEnabled ? colorScheme.onPrimary : colorScheme.onSurfaceVariant;
        borderColor = null;
        break;
      case ButtonVariant.secondary:
        backgroundColor = colorScheme.surface;
        foregroundColor =
            isEnabled ? colorScheme.primary : colorScheme.onSurfaceVariant;
        borderColor =
            isEnabled
                ? colorScheme.outline
                : colorScheme.surfaceContainerHighest;
        break;
      case ButtonVariant.outline:
        backgroundColor = Colors.transparent;
        foregroundColor =
            isEnabled ? colorScheme.primary : colorScheme.onSurfaceVariant;
        borderColor =
            isEnabled
                ? colorScheme.primary
                : colorScheme.surfaceContainerHighest;
        break;
    }

    double height;
    EdgeInsets padding;
    TextStyle textStyle;

    switch (size) {
      case ButtonSize.small:
        height = 36;
        padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
        textStyle = theme.textTheme.labelMedium!.copyWith(
          color: foregroundColor,
        );
        break;
      case ButtonSize.medium:
        height = 48;
        padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 12);
        textStyle = theme.textTheme.labelLarge!.copyWith(
          color: foregroundColor,
        );
        break;
      case ButtonSize.large:
        height = 56;
        padding = const EdgeInsets.symmetric(horizontal: 32, vertical: 16);
        textStyle = theme.textTheme.titleMedium!.copyWith(
          color: foregroundColor,
        );
        break;
    }

    return SizedBox(
      height: height,
      child: ElevatedButton(
        onPressed: (isEnabled && !isLoading) ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          side: borderColor != null ? BorderSide(color: borderColor) : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: padding,
          elevation: variant == ButtonVariant.primary ? 2 : 0,
        ),
        child:
            isLoading
                ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
                  ),
                )
                : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null) ...[
                      Icon(icon, size: 18),
                      const SizedBox(width: 8),
                    ],
                    Text(text, style: textStyle),
                  ],
                ),
      ),
    );
  }
}

enum ButtonVariant { primary, secondary, outline }

enum ButtonSize { small, medium, large }
