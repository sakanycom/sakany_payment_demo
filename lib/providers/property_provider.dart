import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../models/property_model.dart';

class PropertyProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  
  List<PropertyModel> _properties = [];
  PropertyModel? _selectedProperty;
  bool _isLoading = false;
  String? _error;
  
  // Filters
  String? _selectedCity;
  double? _minPrice;
  double? _maxPrice;
  String? _selectedPropertyType;
  List<String> _selectedAmenities = [];
  
  List<PropertyModel> get properties => _properties;
  PropertyModel? get selectedProperty => _selectedProperty;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  String? get selectedCity => _selectedCity;
  double? get minPrice => _minPrice;
  double? get maxPrice => _maxPrice;
  String? get selectedPropertyType => _selectedPropertyType;
  List<String> get selectedAmenities => _selectedAmenities;
  
  void loadProperties() {
    _isLoading = true;
    notifyListeners();
    
    _firestoreService.getProperties(
      city: _selectedCity,
      minPrice: _minPrice,
      maxPrice: _maxPrice,
      propertyType: _selectedPropertyType,
      amenities: _selectedAmenities.isNotEmpty ? _selectedAmenities : null,
    ).listen(
      (properties) {
        _properties = properties;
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
  
  Future<void> loadPropertyById(String propertyId) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      _selectedProperty = await _firestoreService.getProperty(propertyId);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void setFilters({
    String? city,
    double? minPrice,
    double? maxPrice,
    String? propertyType,
    List<String>? amenities,
  }) {
    _selectedCity = city;
    _minPrice = minPrice;
    _maxPrice = maxPrice;
    _selectedPropertyType = propertyType;
    _selectedAmenities = amenities ?? [];
    notifyListeners();
    loadProperties();
  }
  
  void clearFilters() {
    _selectedCity = null;
    _minPrice = null;
    _maxPrice = null;
    _selectedPropertyType = null;
    _selectedAmenities = [];
    notifyListeners();
    loadProperties();
  }
  
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
