import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';

enum ButtonStyleType { container, outline, plain, text }
enum ButtonSize { xLarge, large, medium, small, xSmall }

class AppButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final ButtonStyleType styleType;
  final ButtonSize size;
  final bool active;
  final Widget? iconLeft;
  final Widget? iconRight;
  final bool expanded;
  final bool underline;

  const AppButton({
    Key? key,
    required this.label,
    this.onPressed,
    this.styleType = ButtonStyleType.container,
    this.size = ButtonSize.xLarge,
    this.active = true,
    this.iconLeft,
    this.iconRight,
    this.expanded = false,
    this.underline = false,
  }) : super(key: key);

  // Small size constructor
  const AppButton.small({
    Key? key,
    required this.label,
    this.onPressed,
    this.styleType = ButtonStyleType.container,
    this.active = true,
    this.iconLeft,
    this.iconRight,
    this.expanded = false,
    this.underline = false,
  })  : size = ButtonSize.small,
        super(key: key);

  // Medium size constructor
  const AppButton.medium({
    Key? key,
    required this.label,
    this.onPressed,
    this.styleType = ButtonStyleType.container,
    this.active = true,
    this.iconLeft,
    this.iconRight,
    this.expanded = false,
    this.underline = false,
  })  : size = ButtonSize.medium,
        super(key: key);

  // Large size constructor
  const AppButton.large({
    Key? key,
    required this.label,
    this.onPressed,
    this.styleType = ButtonStyleType.container,
    this.active = true,
    this.iconLeft,
    this.iconRight,
    this.expanded = false,
    this.underline = false,
  })  : size = ButtonSize.large,
        super(key: key);

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _isPressed = false;

  double _getHeight() {
    switch (widget.size) {
      case ButtonSize.xLarge:
        return 48;
      case ButtonSize.large:
        return 36;
      case ButtonSize.medium:
        return 32;
      case ButtonSize.small:
        return 28;
      case ButtonSize.xSmall:
        return 24;
    }
  }

  double _getMinWidth() {
    switch (widget.size) {
      case ButtonSize.xLarge:
        return 150;
      case ButtonSize.large:
        return 120;
      default:
        return 0;
    }
  }

  EdgeInsets _getPadding() {
    switch (widget.size) {
      case ButtonSize.xLarge:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 12);
      case ButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 6);
      case ButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 6);
      case ButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 4);
      case ButtonSize.xSmall:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 2);
    }
  }

  TextStyle _getTextStyle() {
    final bool shouldUnderline = widget.styleType == ButtonStyleType.text || widget.underline;
    
    switch (widget.size) {
      case ButtonSize.xLarge:
      case ButtonSize.large:
        return AppTypography.labelLarge.copyWith(
          decoration: shouldUnderline ? TextDecoration.underline : null,
          decorationColor: shouldUnderline ? AppColors.primaryMain : null,
        );
      default:
        return AppTypography.labelMedium.copyWith(
          decoration: shouldUnderline ? TextDecoration.underline : null,
          decorationColor: shouldUnderline ? AppColors.primaryMain : null,
        );
    }
  }

  Color _getBackgroundColor() {
    switch (widget.styleType) {
      case ButtonStyleType.container:
        return AppColors.primaryMain;
      case ButtonStyleType.outline:
        return Colors.transparent;
      case ButtonStyleType.plain:
        return AppColors.backgroundTertiary;
      case ButtonStyleType.text:
        return Colors.transparent;
    }
  }

  Color _getLabelColor() {
    switch (widget.styleType) {
      case ButtonStyleType.container:
        return AppColors.whiteMain;
      case ButtonStyleType.outline:
      case ButtonStyleType.plain:
      case ButtonStyleType.text:
        return AppColors.primaryMain;
    }
  }

  BoxBorder? _getBorder() {
    if (widget.styleType == ButtonStyleType.outline) {
      return Border.all(color: AppColors.primaryMain, width: 1);
    }
    return null;
  }

  double _getOpacity() {
    if (!widget.active) return 0.5;
    if (_isPressed) return 0.5;
    return 1.0;
  }

  List<BoxShadow>? _getBoxShadow() {
    if (widget.styleType == ButtonStyleType.plain) {
      return [
        const BoxShadow(
          color: Color(0x1A000000),
          offset: Offset(0, 1),
          blurRadius: 3,
        ),
      ];
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: _getOpacity(),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: _getHeight(),
          minWidth: widget.expanded ? double.infinity : _getMinWidth(),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: _getBackgroundColor(),
            border: _getBorder(),
            borderRadius: BorderRadius.circular(9999),
            boxShadow: _getBoxShadow(),
          ),
          child: Material(
            type: MaterialType.transparency,
            child: GestureDetector(
              onTap: widget.active ? widget.onPressed : null,
              onTapDown: (_) => setState(() => _isPressed = true),
              onTapUp: (_) => setState(() => _isPressed = false),
              onTapCancel: () => setState(() => _isPressed = false),
              child: Padding(
                padding: _getPadding(),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: widget.expanded ? MainAxisSize.max : MainAxisSize.min,
                  children: [
                    if (widget.iconLeft != null) ...[
                      widget.iconLeft!,
                      const SizedBox(width: 8),
                    ],
                    Text(
                      widget.label,
                      style: _getTextStyle().copyWith(
                        color: _getLabelColor(),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (widget.iconRight != null) ...[
                      const SizedBox(width: 8),
                      widget.iconRight!,
                    ]
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
