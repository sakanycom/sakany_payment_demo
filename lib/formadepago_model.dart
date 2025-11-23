import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FormadepagoModel {
  TextEditingController? textController;
  FocusNode? textFieldFocusNode;
  bool appled = false;
  
  // Mocking nested model
  dynamic descuentoModel; // Using dynamic for simplicity or create a class

  void dispose() {
    textController?.dispose();
    textFieldFocusNode?.dispose();
  }
  
  String? Function(BuildContext, String?)? get textControllerValidator => (context, val) => null;
}

// Helper to wrap models
Widget wrapWithModel({
  required dynamic model,
  required VoidCallback updateCallback,
  required Widget child,
}) {
  return child;
}
