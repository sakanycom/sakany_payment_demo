import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/property_model.dart';
import '../models/booking_model.dart';
import '../models/review_model.dart';
import '../models/message_model.dart';
import '../models/transaction_model.dart';
import '../core/constants/app_constants.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // ========== USER OPERATIONS ==========
  
  Future<UserModel?> getUser(String userId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .get();
      
      if (doc.exists) {
        return UserModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Error getting user: $e');
    }
  }
  
  Future<void> updateUser(String userId, Map<String, dynamic> data) async {
    try {
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .update({...data, 'updatedAt': FieldValue.serverTimestamp()});
    } catch (e) {
      throw Exception('Error updating user: $e');
    }
  }
  
  // ========== PROPERTY OPERATIONS ==========
  
  Future<String> addProperty(PropertyModel property) async {
    try {
      final docRef = await _firestore
          .collection(AppConstants.propertiesCollection)
          .add(property.toFirestore());
      return docRef.id;
    } catch (e) {
      throw Exception('Error adding property: $e');
    }
  }
  
  Future<void> updateProperty(String propertyId, Map<String, dynamic> data) async {
    try {
      await _firestore
          .collection(AppConstants.propertiesCollection)
          .doc(propertyId)
          .update({...data, 'updatedAt': FieldValue.serverTimestamp()});
    } catch (e) {
      throw Exception('Error updating property: $e');
    }
  }
  
  Future<void> deleteProperty(String propertyId) async {
    try {
      await _firestore
          .collection(AppConstants.propertiesCollection)
          .doc(propertyId)
          .delete();
    } catch (e) {
      throw Exception('Error deleting property: $e');
    }
  }
  
  Future<PropertyModel?> getProperty(String propertyId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.propertiesCollection)
          .doc(propertyId)
          .get();
      
      if (doc.exists) {
        return PropertyModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Error getting property: $e');
    }
  }
  
  Stream<List<PropertyModel>> getProperties({
    int? limit,
    String? city,
    double? minPrice,
    double? maxPrice,
    String? propertyType,
    List<String>? amenities,
  }) {
    try {
      Query query = _firestore.collection(AppConstants.propertiesCollection);
      
      // Apply filters
      query = query.where('isAvailable', isEqualTo: true);
      
      if (city != null) {
        query = query.where('city', isEqualTo: city);
      }
      
      if (minPrice != null) {
        query = query.where('price', isGreaterThanOrEqualTo: minPrice);
      }
      
      if (maxPrice != null) {
        query = query.where('price', isLessThanOrEqualTo: maxPrice);
      }
      
      if (propertyType != null) {
        query = query.where('propertyType', isEqualTo: propertyType);
      }
      
      if (amenities != null && amenities.isNotEmpty) {
        query = query.where('amenities', arrayContainsAny: amenities);
      }
      
      // Order by created date
      query = query.orderBy('createdAt', descending: true);
      
      if (limit != null) {
        query = query.limit(limit);
      }
      
      return query.snapshots().map((snapshot) {
        return snapshot.docs
            .map((doc) => PropertyModel.fromFirestore(doc))
            .toList();
      });
    } catch (e) {
      throw Exception('Error getting properties: $e');
    }
  }
  
  Stream<List<PropertyModel>> getLandlordProperties(String landlordId) {
    try {
      return _firestore
          .collection(AppConstants.propertiesCollection)
          .where('landlordId', isEqualTo: landlordId)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => PropertyModel.fromFirestore(doc))
            .toList();
      });
    } catch (e) {
      throw Exception('Error getting landlord properties: $e');
    }
  }
  
  // ========== BOOKING OPERATIONS ==========
  
  Future<String> createBooking(BookingModel booking) async {
    try {
      final docRef = await _firestore
          .collection(AppConstants.bookingsCollection)
          .add(booking.toFirestore());
      return docRef.id;
    } catch (e) {
      throw Exception('Error creating booking: $e');
    }
  }
  
  Future<void> updateBooking(String bookingId, Map<String, dynamic> data) async {
    try {
      await _firestore
          .collection(AppConstants.bookingsCollection)
          .doc(bookingId)
          .update({...data, 'updatedAt': FieldValue.serverTimestamp()});
    } catch (e) {
      throw Exception('Error updating booking: $e');
    }
  }
  
  Future<BookingModel?> getBooking(String bookingId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.bookingsCollection)
          .doc(bookingId)
          .get();
      
      if (doc.exists) {
        return BookingModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Error getting booking: $e');
    }
  }
  
  Stream<List<BookingModel>> getStudentBookings(String studentId) {
    try {
      return _firestore
          .collection(AppConstants.bookingsCollection)
          .where('studentId', isEqualTo: studentId)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => BookingModel.fromFirestore(doc))
            .toList();
      });
    } catch (e) {
      throw Exception('Error getting student bookings: $e');
    }
  }
  
  Stream<List<BookingModel>> getLandlordBookings(String landlordId) {
    try {
      return _firestore
          .collection(AppConstants.bookingsCollection)
          .where('landlordId', isEqualTo: landlordId)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => BookingModel.fromFirestore(doc))
            .toList();
      });
    } catch (e) {
      throw Exception('Error getting landlord bookings: $e');
    }
  }
  
  // ========== REVIEW OPERATIONS ==========
  
  Future<String> addReview(ReviewModel review) async {
    try {
      final docRef = await _firestore
          .collection(AppConstants.reviewsCollection)
          .add(review.toFirestore());
      
      // Update property rating
      await _updatePropertyRating(review.propertyId);
      
      return docRef.id;
    } catch (e) {
      throw Exception('Error adding review: $e');
    }
  }
  
  Stream<List<ReviewModel>> getPropertyReviews(String propertyId) {
    try {
      return _firestore
          .collection(AppConstants.reviewsCollection)
          .where('propertyId', isEqualTo: propertyId)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => ReviewModel.fromFirestore(doc))
            .toList();
      });
    } catch (e) {
      throw Exception('Error getting reviews: $e');
    }
  }
  
  Future<void> _updatePropertyRating(String propertyId) async {
    try {
      final reviews = await _firestore
          .collection(AppConstants.reviewsCollection)
          .where('propertyId', isEqualTo: propertyId)
          .get();
      
      if (reviews.docs.isEmpty) return;
      
      double totalRating = 0;
      for (var doc in reviews.docs) {
        totalRating += (doc.data()['rating'] ?? 0).toDouble();
      }
      
      final averageRating = totalRating / reviews.docs.length;
      
      await _firestore
          .collection(AppConstants.propertiesCollection)
          .doc(propertyId)
          .update({
        'rating': averageRating,
        'totalReviews': reviews.docs.length,
      });
    } catch (e) {
      throw Exception('Error updating property rating: $e');
    }
  }
  
  // ========== MESSAGE OPERATIONS ==========
  
  Future<String> sendMessage(MessageModel message) async {
    try {
      final docRef = await _firestore
          .collection(AppConstants.messagesCollection)
          .add(message.toFirestore());
      
      // Update conversation
      await _updateConversation(message);
      
      return docRef.id;
    } catch (e) {
      throw Exception('Error sending message: $e');
    }
  }
  
  Stream<List<MessageModel>> getMessages(String conversationId) {
    try {
      return _firestore
          .collection(AppConstants.messagesCollection)
          .where('conversationId', isEqualTo: conversationId)
          .orderBy('createdAt', descending: true)
          .limit(AppConstants.messagesPerPage)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => MessageModel.fromFirestore(doc))
            .toList();
      });
    } catch (e) {
      throw Exception('Error getting messages: $e');
    }
  }
  
  Future<void> markMessageAsRead(String messageId) async {
    try {
      await _firestore
          .collection(AppConstants.messagesCollection)
          .doc(messageId)
          .update({'isRead': true});
    } catch (e) {
      throw Exception('Error marking message as read: $e');
    }
  }
  
  Future<void> _updateConversation(MessageModel message) async {
    try {
      final conversationRef = _firestore
          .collection(AppConstants.conversationsCollection)
          .doc(message.conversationId);
      
      await conversationRef.set({
        'lastMessage': message.content,
        'lastMessageTime': FieldValue.serverTimestamp(),
        'unreadCount.${message.receiverId}': FieldValue.increment(1),
      }, SetOptions(merge: true));
    } catch (e) {
      throw Exception('Error updating conversation: $e');
    }
  }
  
  // ========== TRANSACTION OPERATIONS ==========
  
  Future<String> createTransaction(TransactionModel transaction) async {
    try {
      final docRef = await _firestore
          .collection(AppConstants.transactionsCollection)
          .add(transaction.toFirestore());
      return docRef.id;
    } catch (e) {
      throw Exception('Error creating transaction: $e');
    }
  }
  
  Future<void> updateTransaction(String transactionId, Map<String, dynamic> data) async {
    try {
      await _firestore
          .collection(AppConstants.transactionsCollection)
          .doc(transactionId)
          .update(data);
    } catch (e) {
      throw Exception('Error updating transaction: $e');
    }
  }
  
  Stream<List<TransactionModel>> getUserTransactions(String userId) {
    try {
      return _firestore
          .collection(AppConstants.transactionsCollection)
          .where('studentId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((doc) => TransactionModel.fromFirestore(doc))
            .toList();
      });
    } catch (e) {
      throw Exception('Error getting transactions: $e');
    }
  }
}
