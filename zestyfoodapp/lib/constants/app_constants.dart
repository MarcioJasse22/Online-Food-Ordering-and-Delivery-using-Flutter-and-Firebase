class AppConstants {
  // App Information
  static const String appName = 'Zesty Foods';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Delicious food delivery app';
  
  // API Endpoints
  static const String baseUrl = 'https://api.zestyfoods.com';
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String mealsEndpoint = '/meals';
  static const String ordersEndpoint = '/orders';
  static const String profileEndpoint = '/profile';
  
  // Shared Preferences Keys
  static const String userTokenKey = 'user_token';
  static const String userIdKey = 'user_id';
  static const String userEmailKey = 'user_email';
  static const String userRoleKey = 'user_role';
  static const String isLoggedInKey = 'is_logged_in';
  static const String languageKey = 'language';
  static const String themeKey = 'theme';
  
  // Payment Constants
  static const String currency = 'INR';
  static const String paymentSuccessUrl = 'https://zestyfoods.com/payment/success';
  static const String paymentFailureUrl = 'https://zestyfoods.com/payment/failure';
  
  // Map Constants
  static const double defaultLatitude = 20.5937;
  static const double defaultLongitude = 78.9629;
  static const double defaultZoom = 13.0;
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 16.0;
  static const double defaultRadius = 8.0;
  static const double defaultElevation = 4.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Error Messages
  static const String networkError = 'Network error. Please check your connection.';
  static const String serverError = 'Server error. Please try again later.';
  static const String unknownError = 'An unknown error occurred.';
  static const String invalidCredentials = 'Invalid email or password.';
  static const String emailAlreadyExists = 'Email already exists.';
  
  // Success Messages
  static const String loginSuccess = 'Login successful!';
  static const String registerSuccess = 'Registration successful!';
  static const String orderPlaced = 'Order placed successfully!';
  static const String profileUpdated = 'Profile updated successfully!';
  
  // Validation Messages
  static const String emailRequired = 'Email is required';
  static const String passwordRequired = 'Password is required';
  static const String nameRequired = 'Name is required';
  static const String phoneRequired = 'Phone number is required';
  static const String addressRequired = 'Address is required';
  
  // Order Status
  static const String orderPending = 'Pending';
  static const String orderConfirmed = 'Confirmed';
  static const String orderPreparing = 'Preparing';
  static const String orderReady = 'Ready for pickup';
  static const String orderDelivered = 'Delivered';
  static const String orderCancelled = 'Cancelled';
}
