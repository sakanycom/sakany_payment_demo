import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FFLocalizations {
  static FFLocalizations of(BuildContext context) => FFLocalizations();
  String getText(String key) => key; // Simplified: just return key or placeholder
  String get languageCode => 'en';
}

String valueOrDefault<T>(T? value, T defaultValue) =>
    (value != null) ? value.toString() : defaultValue.toString();

String dateTimeFormat(String format, DateTime dateTime, {String? locale}) {
  return DateFormat(format, locale).format(dateTime);
}

String formatNumber(
  num? value, {
  required FormatType formatType,
  DecimalType? decimalType,
  String? currency,
}) {
  if (value == null) return '';
  return '\$${value.toStringAsFixed(2)}'; // Simplified
}

enum FormatType { decimal, percent, scientific, compact, compactLong, custom }
enum DecimalType { automatic, periodDecimal, commaDecimal }

extension BuildContextExtension on BuildContext {
  void safePop() {
    if (Navigator.canPop(this)) {
      Navigator.pop(this);
    }
  }
}

void logFirebaseEvent(String eventName, {Map<String, dynamic>? parameters}) {
  print('Firebase Event: $eventName, params: $parameters');
}

void safeSetState(VoidCallback fn) {
  fn();
}

// Mocking currentUserDocument
class UserDocument {
  String? invitecode;
  List<String>? listadecodigosdeinvitacion;
  UserDocument({this.invitecode, this.listadecodigosdeinvitacion});
}

UserDocument? currentUserDocument = UserDocument(
  invitecode: 'CODE123',
  listadecodigosdeinvitacion: ['CODE123', 'TEST999'],
);
