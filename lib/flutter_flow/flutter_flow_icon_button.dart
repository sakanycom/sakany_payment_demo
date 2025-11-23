import 'package:flutter/material.dart';

class FlutterFlowIconButton extends StatelessWidget {
  final double? borderRadius;
  final double? buttonSize;
  final Widget icon;
  final VoidCallback? onPressed;

  const FlutterFlowIconButton({
    Key? key,
    this.borderRadius,
    this.buttonSize,
    required this.icon,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: icon,
      onPressed: onPressed,
      iconSize: buttonSize ?? 24,
    );
  }
}
