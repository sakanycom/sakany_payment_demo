import 'package:flutter/material.dart';

class FFButtonWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final FFButtonOptions options;

  const FFButtonWidget({
    Key? key,
    required this.onPressed,
    required this.text,
    required this.options,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: options.color,
        padding: options.padding,
        elevation: options.elevation,
        shape: RoundedRectangleBorder(
          borderRadius: options.borderRadius ?? BorderRadius.zero,
        ),
      ),
      child: Text(
        text,
        style: options.textStyle,
      ),
    );
  }
}

class FFButtonOptions {
  final double? width;
  final double? height;
  final EdgeInsetsDirectional? padding;
  final EdgeInsetsDirectional? iconPadding;
  final Color? color;
  final TextStyle? textStyle;
  final double? elevation;
  final BorderRadius? borderRadius;
  final Color? disabledColor;

  const FFButtonOptions({
    this.width,
    this.height,
    this.padding,
    this.iconPadding,
    this.color,
    this.textStyle,
    this.elevation,
    this.borderRadius,
    this.disabledColor,
  });
}
