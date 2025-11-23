import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:latlong2/latlong.dart';

class PropertyModel {
  final String id;
  final String landlordId;
  final String title;
  final String description;
  final String propertyType; // 'Apartamento', 'Casa', etc.
  final double price; // Monthly rent
  final String currency;
  final List<String> imageUrls;
  final LatLng location;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  final int bedrooms;
  final int bathrooms;
  final double area; // in square meters
  final List<String> amenities;
  final bool isAvailable;
  final DateTime availableFrom;
  final int minStayMonths;
  final bool utilitiesIncluded;
  final double? rating;
  final int? totalReviews;
  final DateTime createdAt;
  final DateTime? updatedAt;
  
  PropertyModel({
    required this.id,
    required this.landlordId,
    required this.title,
    required this.description,
    required this.propertyType,
    required this.price,
    this.currency = 'MXN',
    required this.imageUrls,
    required this.location,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.amenities,
    this.isAvailable = true,
    required this.availableFrom,
    this.minStayMonths = 1,
    this.utilitiesIncluded = false,
    this.rating,
    this.totalReviews,
    required this.createdAt,
    this.updatedAt,
  });
  
  // From Firestore
  factory PropertyModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final geoPoint = data['location'] as GeoPoint;
    
    return PropertyModel(
      id: doc.id,
      landlordId: data['landlordId'] ?? '',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      propertyType: data['propertyType'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      currency: data['currency'] ?? 'MXN',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      location: LatLng(geoPoint.latitude, geoPoint.longitude),
      address: data['address'] ?? '',
      city: data['city'] ?? '',
      state: data['state'] ?? '',
      zipCode: data['zipCode'] ?? '',
      bedrooms: data['bedrooms'] ?? 0,
      bathrooms: data['bathrooms'] ?? 0,
      area: (data['area'] ?? 0).toDouble(),
      amenities: List<String>.from(data['amenities'] ?? []),
      isAvailable: data['isAvailable'] ?? true,
      availableFrom: (data['availableFrom'] as Timestamp).toDate(),
      minStayMonths: data['minStayMonths'] ?? 1,
      utilitiesIncluded: data['utilitiesIncluded'] ?? false,
      rating: data['rating']?.toDouble(),
      totalReviews: data['totalReviews'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: data['updatedAt'] != null 
          ? (data['updatedAt'] as Timestamp).toDate() 
          : null,
    );
  }
  
  // To Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'landlordId': landlordId,
      'title': title,
      'description': description,
      'propertyType': propertyType,
      'price': price,
      'currency': currency,
      'imageUrls': imageUrls,
      'location': GeoPoint(location.latitude, location.longitude),
      'address': address,
      'city': city,
      'state': state,
      'zipCode': zipCode,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'area': area,
      'amenities': amenities,
      'isAvailable': isAvailable,
      'availableFrom': Timestamp.fromDate(availableFrom),
      'minStayMonths': minStayMonths,
      'utilitiesIncluded': utilitiesIncluded,
      'rating': rating,
      'totalReviews': totalReviews,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }
  
  PropertyModel copyWith({
    String? id,
    String? landlordId,
    String? title,
    String? description,
    String? propertyType,
    double? price,
    String? currency,
    List<String>? imageUrls,
    LatLng? location,
    String? address,
    String? city,
    String? state,
    String? zipCode,
    int? bedrooms,
    int? bathrooms,
    double? area,
    List<String>? amenities,
    bool? isAvailable,
    DateTime? availableFrom,
    int? minStayMonths,
    bool? utilitiesIncluded,
    double? rating,
    int? totalReviews,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PropertyModel(
      id: id ?? this.id,
      landlordId: landlordId ?? this.landlordId,
      title: title ?? this.title,
      description: description ?? this.description,
      propertyType: propertyType ?? this.propertyType,
      price: price ?? this.price,
      currency: currency ?? this.currency,
      imageUrls: imageUrls ?? this.imageUrls,
      location: location ?? this.location,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      area: area ?? this.area,
      amenities: amenities ?? this.amenities,
      isAvailable: isAvailable ?? this.isAvailable,
      availableFrom: availableFrom ?? this.availableFrom,
      minStayMonths: minStayMonths ?? this.minStayMonths,
      utilitiesIncluded: utilitiesIncluded ?? this.utilitiesIncluded,
      rating: rating ?? this.rating,
      totalReviews: totalReviews ?? this.totalReviews,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
