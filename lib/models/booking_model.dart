import 'package:cloud_firestore/cloud_firestore.dart';

class BookingModel {
  final String id;
  final String propertyId;
  final String studentId;
  final String landlordId;
  final DateTime startDate;
  final DateTime endDate;
  final int durationMonths;
  final double totalAmount;
  final String currency;
  final String status; // 'pending', 'confirmed', 'cancelled', 'completed'
  final String? specialRequests;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? cancellationReason;
  final DateTime? cancelledAt;
  
  BookingModel({
    required this.id,
    required this.propertyId,
    required this.studentId,
    required this.landlordId,
    required this.startDate,
    required this.endDate,
    required this.durationMonths,
    required this.totalAmount,
    this.currency = 'MXN',
    required this.status,
    this.specialRequests,
    required this.createdAt,
    this.updatedAt,
    this.cancellationReason,
    this.cancelledAt,
  });
  
  // From Firestore
  factory BookingModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return BookingModel(
      id: doc.id,
      propertyId: data['propertyId'] ?? '',
      studentId: data['studentId'] ?? '',
      landlordId: data['landlordId'] ?? '',
      startDate: (data['startDate'] as Timestamp).toDate(),
      endDate: (data['endDate'] as Timestamp).toDate(),
      durationMonths: data['durationMonths'] ?? 0,
      totalAmount: (data['totalAmount'] ?? 0).toDouble(),
      currency: data['currency'] ?? 'MXN',
      status: data['status'] ?? 'pending',
      specialRequests: data['specialRequests'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: data['updatedAt'] != null 
          ? (data['updatedAt'] as Timestamp).toDate() 
          : null,
      cancellationReason: data['cancellationReason'],
      cancelledAt: data['cancelledAt'] != null 
          ? (data['cancelledAt'] as Timestamp).toDate() 
          : null,
    );
  }
  
  // To Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'propertyId': propertyId,
      'studentId': studentId,
      'landlordId': landlordId,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'durationMonths': durationMonths,
      'totalAmount': totalAmount,
      'currency': currency,
      'status': status,
      'specialRequests': specialRequests,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
      'cancellationReason': cancellationReason,
      'cancelledAt': cancelledAt != null ? Timestamp.fromDate(cancelledAt!) : null,
    };
  }
  
  BookingModel copyWith({
    String? id,
    String? propertyId,
    String? studentId,
    String? landlordId,
    DateTime? startDate,
    DateTime? endDate,
    int? durationMonths,
    double? totalAmount,
    String? currency,
    String? status,
    String? specialRequests,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? cancellationReason,
    DateTime? cancelledAt,
  }) {
    return BookingModel(
      id: id ?? this.id,
      propertyId: propertyId ?? this.propertyId,
      studentId: studentId ?? this.studentId,
      landlordId: landlordId ?? this.landlordId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      durationMonths: durationMonths ?? this.durationMonths,
      totalAmount: totalAmount ?? this.totalAmount,
      currency: currency ?? this.currency,
      status: status ?? this.status,
      specialRequests: specialRequests ?? this.specialRequests,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      cancelledAt: cancelledAt ?? this.cancelledAt,
    );
  }
}
