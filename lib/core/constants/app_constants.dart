class AppConstants {
  // App Info
  static const String appName = 'Rentas Estudiantiles';
  static const String appVersion = '1.0.0';
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String propertiesCollection = 'properties';
  static const String bookingsCollection = 'bookings';
  static const String reviewsCollection = 'reviews';
  static const String messagesCollection = 'messages';
  static const String conversationsCollection = 'conversations';
  static const String transactionsCollection = 'transactions';
  static const String notificationsCollection = 'notifications';
  
  // User Types
  static const String userTypeStudent = 'student';
  static const String userTypeLandlord = 'landlord';
  static const String userTypeAdmin = 'admin';
  
  // Booking Status
  static const String bookingStatusPending = 'pending';
  static const String bookingStatusConfirmed = 'confirmed';
  static const String bookingStatusCancelled = 'cancelled';
  static const String bookingStatusCompleted = 'completed';
  
  // Payment Status
  static const String paymentStatusPending = 'pending';
  static const String paymentStatusSuccess = 'success';
  static const String paymentStatusFailed = 'failed';
  static const String paymentStatusRefunded = 'refunded';
  
  // Property Types
  static const List<String> propertyTypes = [
    'Apartamento',
    'Casa',
    'Habitación',
    'Estudio',
    'Residencia',
  ];
  
  // Amenities
  static const List<String> amenities = [
    'WiFi',
    'Aire Acondicionado',
    'Calefacción',
    'Cocina',
    'Lavadora',
    'Estacionamiento',
    'Balcón',
    'Amueblado',
    'Mascotas Permitidas',
    'Gimnasio',
    'Piscina',
    'Seguridad 24/7',
  ];
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxPropertyImages = 10;
  static const int maxMessageLength = 500;
  
  // Pagination
  static const int propertiesPerPage = 20;
  static const int messagesPerPage = 50;
  static const int reviewsPerPage = 10;
  
  // Map
  static const double defaultLatitude = 19.4326; // Mexico City
  static const double defaultLongitude = -99.1332;
  static const double defaultZoom = 13.0;
  
  // Image Upload
  static const int maxImageSizeKB = 2048; // 2MB
  static const int imageQuality = 85;
  
  // Paymob (will be configured with API keys)
  static const String paymobApiUrl = 'https://accept.paymob.com/api';
  
  // Error Messages
  static const String errorGeneric = 'Ocurrió un error. Por favor intenta de nuevo.';
  static const String errorNetwork = 'Error de conexión. Verifica tu internet.';
  static const String errorAuth = 'Error de autenticación. Por favor inicia sesión nuevamente.';
  static const String errorPermission = 'Permiso denegado.';
  
  // Success Messages
  static const String successLogin = 'Inicio de sesión exitoso';
  static const String successRegister = 'Registro exitoso';
  static const String successPropertyAdded = 'Propiedad agregada exitosamente';
  static const String successBookingCreated = 'Reserva creada exitosamente';
  static const String successPayment = 'Pago procesado exitosamente';
}
