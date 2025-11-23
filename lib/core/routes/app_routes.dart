import 'package:flutter/material.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/auth/reset_password_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/properties/property_list_screen.dart';
import '../../screens/properties/property_detail_screen.dart';
import '../../screens/properties/add_property_screen.dart';
import '../../screens/properties/edit_property_screen.dart';
import '../../screens/properties/map_view_screen.dart';
import '../../screens/dashboard/student_dashboard_screen.dart';
import '../../screens/dashboard/landlord_dashboard_screen.dart';
import '../../screens/booking/booking_request_screen.dart';
import '../../screens/booking/booking_history_screen.dart';
import '../../screens/payment/payment_screen.dart';
import '../../screens/payment/payment_confirmation_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/profile/edit_profile_screen.dart';
import '../../screens/profile/settings_screen.dart';
import '../../screens/messages/messages_screen.dart';
import '../../screens/messages/chat_screen.dart';
import '../../screens/reviews/reviews_screen.dart';
import '../../screens/favorites/favorites_screen.dart';

class AppRoutes {
  // Route Names
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String resetPassword = '/reset-password';
  static const String home = '/home';
  static const String propertyList = '/properties';
  static const String propertyDetail = '/property-detail';
  static const String addProperty = '/add-property';
  static const String editProperty = '/edit-property';
  static const String mapView = '/map-view';
  static const String studentDashboard = '/student-dashboard';
  static const String landlordDashboard = '/landlord-dashboard';
  static const String bookingRequest = '/booking-request';
  static const String bookingHistory = '/booking-history';
  static const String payment = '/payment';
  static const String paymentConfirmation = '/payment-confirmation';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';
  static const String messages = '/messages';
  static const String chat = '/chat';
  static const String reviews = '/reviews';
  static const String favorites = '/favorites';
  
  // Route Map
  static Map<String, WidgetBuilder> get routes {
    return {
      splash: (context) => const SplashScreen(),
      onboarding: (context) => const OnboardingScreen(),
      login: (context) => const LoginScreen(),
      register: (context) => const RegisterScreen(),
      resetPassword: (context) => const ResetPasswordScreen(),
      home: (context) => const HomeScreen(),
      propertyList: (context) => const PropertyListScreen(),
      mapView: (context) => const MapViewScreen(),
      studentDashboard: (context) => const StudentDashboardScreen(),
      landlordDashboard: (context) => const LandlordDashboardScreen(),
      addProperty: (context) => const AddPropertyScreen(),
      bookingHistory: (context) => const BookingHistoryScreen(),
      profile: (context) => const ProfileScreen(),
      editProfile: (context) => const EditProfileScreen(),
      settings: (context) => const SettingsScreen(),
      messages: (context) => const MessagesScreen(),
      reviews: (context) => const ReviewsScreen(),
      favorites: (context) => const FavoritesScreen(),
    };
  }
  
  // On Generate Route (for routes with arguments)
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case propertyDetail:
        final propertyId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (context) => PropertyDetailScreen(propertyId: propertyId),
        );
        
      case editProperty:
        final propertyId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (context) => EditPropertyScreen(propertyId: propertyId),
        );
        
      case bookingRequest:
        final propertyId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (context) => BookingRequestScreen(propertyId: propertyId),
        );
        
      case payment:
        final bookingId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (context) => PaymentScreen(bookingId: bookingId),
        );
        
      case paymentConfirmation:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (context) => PaymentConfirmationScreen(
            bookingId: args['bookingId'],
            transactionId: args['transactionId'],
          ),
        );
        
      case chat:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (context) => ChatScreen(
            conversationId: args['conversationId'],
            recipientId: args['recipientId'],
            recipientName: args['recipientName'],
          ),
        );
        
      default:
        return null;
    }
  }
}
