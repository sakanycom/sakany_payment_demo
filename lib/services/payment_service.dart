import 'package:cloud_functions/cloud_functions.dart';

class PaymentService {
  final FirebaseFunctions _functions = FirebaseFunctions.instance;

  // Initialize card payment via Cloud Function
  Future<Map<String, dynamic>> initiateCardPayment({
    required double amount,
    required String currency,
    required Map<String, dynamic> billingData,
    required String bookingId,
  }) async {
    try {
      final result =
          await _functions.httpsCallable('initiateCardPayment').call({
        'amount': amount,
        'currency': currency,
        'billingData': billingData,
        'bookingId': bookingId,
      });

      return {
        'success': result.data['success'],
        'iframeUrl': result.data['iframeUrl'],
        'transactionId': result.data['transactionId'],
        'orderId': result.data['orderId'],
      };
    } catch (e) {
      throw Exception('Error initiating card payment: $e');
    }
  }

  // Initialize wallet payment via Cloud Function
  Future<Map<String, dynamic>> initiateWalletPayment({
    required double amount,
    required String currency,
    required Map<String, dynamic> billingData,
    required String mobileNumber,
    required String bookingId,
  }) async {
    try {
      final result =
          await _functions.httpsCallable('initiateWalletPayment').call({
        'amount': amount,
        'currency': currency,
        'billingData': billingData,
        'mobileNumber': mobileNumber,
        'bookingId': bookingId,
      });

      return {
        'success': result.data['success'],
        'redirectUrl': result.data['redirectUrl'],
        'iframeUrl': result.data['iframeUrl'],
        'transactionId': result.data['transactionId'],
        'orderId': result.data['orderId'],
      };
    } catch (e) {
      throw Exception('Error initiating wallet payment: $e');
    }
  }

  // Get transaction details via Cloud Function
  Future<Map<String, dynamic>> getTransactionDetails(
      String transactionId) async {
    try {
      final result =
          await _functions.httpsCallable('getTransactionDetails').call({
        'transactionId': transactionId,
      });

      return {
        'success': result.data['success'],
        'transaction': result.data['transaction'],
      };
    } catch (e) {
      throw Exception('Error getting transaction details: $e');
    }
  }
}
