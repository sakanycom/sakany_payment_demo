import 'package:cloud_firestore/cloud_firestore.dart';

class TransactionModel {
  final String id;
  final String bookingId;
  final String studentId;
  final String landlordId;
  final double amount;
  final String currency;
  final String status; // 'pending', 'success', 'failed', 'refunded'
  final String paymentMethod; // 'card', 'wallet'
  final String? paymobTransactionId;
  final String? paymobOrderId;
  final Map<String, dynamic>? paymentDetails;
  final DateTime createdAt;
  final DateTime? completedAt;
  final String? failureReason;
  
  TransactionModel({
    required this.id,
    required this.bookingId,
    required this.studentId,
    required this.landlordId,
    required this.amount,
    this.currency = 'MXN',
    required this.status,
    required this.paymentMethod,
    this.paymobTransactionId,
    this.paymobOrderId,
    this.paymentDetails,
    required this.createdAt,
    this.completedAt,
    this.failureReason,
  });
  
  // From Firestore
  factory TransactionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TransactionModel(
      id: doc.id,
      bookingId: data['bookingId'] ?? '',
      studentId: data['studentId'] ?? '',
      landlordId: data['landlordId'] ?? '',
      amount: (data['amount'] ?? 0).toDouble(),
      currency: data['currency'] ?? 'MXN',
      status: data['status'] ?? 'pending',
      paymentMethod: data['paymentMethod'] ?? '',
      paymobTransactionId: data['paymobTransactionId'],
      paymobOrderId: data['paymobOrderId'],
      paymentDetails: data['paymentDetails'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      completedAt: data['completedAt'] != null 
          ? (data['completedAt'] as Timestamp).toDate() 
          : null,
      failureReason: data['failureReason'],
    );
  }
  
  // To Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'bookingId': bookingId,
      'studentId': studentId,
      'landlordId': landlordId,
      'amount': amount,
      'currency': currency,
      'status': status,
      'paymentMethod': paymentMethod,
      'paymobTransactionId': paymobTransactionId,
      'paymobOrderId': paymobOrderId,
      'paymentDetails': paymentDetails,
      'createdAt': Timestamp.fromDate(createdAt),
      'completedAt': completedAt != null ? Timestamp.fromDate(completedAt!) : null,
      'failureReason': failureReason,
    };
  }
}
