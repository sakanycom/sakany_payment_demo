import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String email;
  final String name;
  final String userType; // 'student' or 'landlord'
  final String? phoneNumber;
  final String? profileImageUrl;
  final String? bio;
  final bool isVerified;
  final DateTime createdAt;
  final DateTime? updatedAt;
  
  // Student specific
  final String? university;
  final String? studentId;
  
  // Landlord specific
  final double? rating;
  final int? totalProperties;
  final int? totalReviews;
  
  UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.userType,
    this.phoneNumber,
    this.profileImageUrl,
    this.bio,
    this.isVerified = false,
    required this.createdAt,
    this.updatedAt,
    this.university,
    this.studentId,
    this.rating,
    this.totalProperties,
    this.totalReviews,
  });
  
  // From Firestore
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      email: data['email'] ?? '',
      name: data['name'] ?? '',
      userType: data['userType'] ?? 'student',
      phoneNumber: data['phoneNumber'],
      profileImageUrl: data['profileImageUrl'],
      bio: data['bio'],
      isVerified: data['isVerified'] ?? false,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: data['updatedAt'] != null 
          ? (data['updatedAt'] as Timestamp).toDate() 
          : null,
      university: data['university'],
      studentId: data['studentId'],
      rating: data['rating']?.toDouble(),
      totalProperties: data['totalProperties'],
      totalReviews: data['totalReviews'],
    );
  }
  
  // To Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'name': name,
      'userType': userType,
      'phoneNumber': phoneNumber,
      'profileImageUrl': profileImageUrl,
      'bio': bio,
      'isVerified': isVerified,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
      'university': university,
      'studentId': studentId,
      'rating': rating,
      'totalProperties': totalProperties,
      'totalReviews': totalReviews,
    };
  }
  
  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? userType,
    String? phoneNumber,
    String? profileImageUrl,
    String? bio,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? university,
    String? studentId,
    double? rating,
    int? totalProperties,
    int? totalReviews,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      userType: userType ?? this.userType,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      bio: bio ?? this.bio,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      university: university ?? this.university,
      studentId: studentId ?? this.studentId,
      rating: rating ?? this.rating,
      totalProperties: totalProperties ?? this.totalProperties,
      totalReviews: totalReviews ?? this.totalReviews,
    );
  }
}
