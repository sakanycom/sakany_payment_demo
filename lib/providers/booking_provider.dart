import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../models/booking_model.dart';

class BookingProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  
  List<BookingModel> _bookings = [];
  BookingModel? _selectedBooking;
  bool _isLoading = false;
  String? _error;
  
  List<BookingModel> get bookings => _bookings;
  BookingModel? get selectedBooking => _selectedBooking;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  void loadStudentBookings(String studentId) {
    _isLoading = true;
    notifyListeners();
    
    _firestoreService.getStudentBookings(studentId).listen(
      (bookings) {
        _bookings = bookings;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (error) {
        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }
  
  void loadLandlordBookings(String landlordId) {
    _isLoading = true;
    notifyListeners();
    
    _firestoreService.getLandlordBookings(landlordId).listen(
      (bookings) {
        _bookings = bookings;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (error) {
        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }
  
  Future<String?> createBooking(BookingModel booking) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      final bookingId = await _firestoreService.createBooking(booking);
      
      _isLoading = false;
      notifyListeners();
      return bookingId;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }
  
  Future<bool> updateBookingStatus(String bookingId, String status) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      await _firestoreService.updateBooking(bookingId, {'status': status});
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
  
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
