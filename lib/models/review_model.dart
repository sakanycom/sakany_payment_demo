import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel {
  final String id;
  final String propertyId;
  final String studentId;
  final String studentName;
  final String? studentImageUrl;
  final String landlordId;
  final double rating; // 1-5
  final String comment;
  final DateTime createdAt;
  final DateTime? updatedAt;
  
  ReviewModel({
    required this.id,
    required this.propertyId,
    required this.studentId,
    required this.studentName,
    this.studentImageUrl,
    required this.landlordId,
    required this.rating,
    required this.comment,
    required this.createdAt,
    this.updatedAt,
  });
  
  // From Firestore
  factory ReviewModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ReviewModel(
      id: doc.id,
      propertyId: data['propertyId'] ?? '',
      studentId: data['studentId'] ?? '',
      studentName: data['studentName'] ?? '',
      studentImageUrl: data['studentImageUrl'],
      landlordId: data['landlordId'] ?? '',
      rating: (data['rating'] ?? 0).toDouble(),
      comment: data['comment'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: data['updatedAt'] != null 
          ? (data['updatedAt'] as Timestamp).toDate() 
          : null,
    );
  }
  
  // To Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'propertyId': propertyId,
      'studentId': studentId,
      'studentName': studentName,
      'studentImageUrl': studentImageUrl,
      'landlordId': landlordId,
      'rating': rating,
      'comment': comment,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }
}
