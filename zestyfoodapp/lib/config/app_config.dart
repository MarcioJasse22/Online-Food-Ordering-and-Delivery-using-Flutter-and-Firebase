class AppConfig {
  // App Information
  static const String appName = 'Zesty Foods';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Delicious food delivery app';
  
  // API Configuration
  static const String apiBaseUrl = 'https://api.zestyfoods.com';
  static const String apiVersion = 'v1';
  static const int apiTimeout = 30000; // 30 seconds
  
  // Payment Configuration
  static const String razorpayKeyId = 'rzp_test_your_test_key_id';
  static const String razorpayKeySecret = 'your_test_secret_key';
  static const String currency = 'INR';
  
  // Maps Configuration
  static const String googleMapsApiKey = 'your_google_maps_api_key';
  static const double defaultLatitude = 20.5937; // India center
  static const double defaultLongitude = 78.9629;
  static const double defaultZoom = 13.0;
  
  // Storage Configuration
  static const String appStorageKey = 'zesty_foods_storage';
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String cartDataKey = 'cart_data';
  static const String favouritesKey = 'favourites';
  static const String settingsKey = 'app_settings';
  
  // UI Configuration
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 16.0;
  static const double defaultRadius = 8.0;
  static const double defaultElevation = 4.0;
  
  // Animation Configuration
  static const int shortAnimationDuration = 200;
  static const int mediumAnimationDuration = 300;
  static const int longAnimationDuration = 500;
  
  // Pagination Configuration
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Cache Configuration
  static const int cacheExpiryHours = 24;
  static const int imageCacheExpiryDays = 7;
  
  // Error Messages
  static const String networkErrorMessage = 'Network error. Please check your connection.';
  static const String serverErrorMessage = 'Server error. Please try again later.';
  static const String unknownErrorMessage = 'An unknown error occurred.';
  static const String timeoutErrorMessage = 'Request timeout. Please try again.';
  
  // Success Messages
  static const String loginSuccessMessage = 'Login successful!';
  static const String registerSuccessMessage = 'Registration successful!';
  static const String orderPlacedMessage = 'Order placed successfully!';
  static const String profileUpdatedMessage = 'Profile updated successfully!';
  static const String itemAddedToCartMessage = 'Item added to cart!';
  static const String itemRemovedFromCartMessage = 'Item removed from cart!';
  
  // Validation Messages
  static const String emailRequiredMessage = 'Email is required';
  static const String passwordRequiredMessage = 'Password is required';
  static const String nameRequiredMessage = 'Name is required';
  static const String phoneRequiredMessage = 'Phone number is required';
  static const String addressRequiredMessage = 'Address is required';
  static const String pinCodeRequiredMessage = 'PIN code is required';
  
  // Order Status
  static const String orderStatusPending = 'Pending';
  static const String orderStatusConfirmed = 'Confirmed';
  static const String orderStatusPreparing = 'Preparing';
  static const String orderStatusReady = 'Ready for pickup';
  static const String orderStatusDelivered = 'Delivered';
  static const String orderStatusCancelled = 'Cancelled';
  
  // Meal Categories
  static const List<String> mealCategories = [
    'All',
    'Breakfast',
    'Lunch',
    'Dinner',
    'Snacks',
    'Beverages',
    'Desserts',
    'Vegetarian',
    'Non-Vegetarian',
    'Vegan',
    'Gluten-Free',
    'Dairy-Free',
  ];
  
  // Payment Methods
  static const List<String> paymentMethods = [
    'Cash on Delivery',
    'Credit Card',
    'Debit Card',
    'UPI',
    'Net Banking',
    'Digital Wallet',
  ];
  
  // Delivery Options
  static const List<String> deliveryOptions = [
    'Home Delivery',
    'Pickup',
    'Dine-in',
  ];
  
  // Notification Types
  static const List<String> notificationTypes = [
    'Order Updates',
    'Promotions',
    'New Meals',
    'Payment Confirmations',
    'Delivery Updates',
  ];
  
  // Language Options
  static const List<Map<String, String>> languageOptions = [
    {'code': 'en', 'name': 'English', 'nativeName': 'English'},
    {'code': 'hi', 'name': 'Hindi', 'nativeName': 'हिंदी'},
    {'code': 'ta', 'name': 'Tamil', 'nativeName': 'தமிழ்'},
    {'code': 'te', 'name': 'Telugu', 'nativeName': 'తెలుగు'},
    {'code': 'bn', 'name': 'Bengali', 'nativeName': 'বাংলা'},
    {'code': 'mr', 'name': 'Marathi', 'nativeName': 'मराठी'},
    {'code': 'gu', 'name': 'Gujarati', 'nativeName': 'ગુજરાતી'},
    {'code': 'kn', 'name': 'Kannada', 'nativeName': 'ಕನ್ನಡ'},
    {'code': 'ml', 'name': 'Malayalam', 'nativeName': 'മലയാളം'},
    {'code': 'pa', 'name': 'Punjabi', 'nativeName': 'ਪੰਜਾਬੀ'},
  ];
  
  // Theme Options
  static const List<String> themeOptions = [
    'System',
    'Light',
    'Dark',
  ];
  
  // Default Settings
  static const Map<String, dynamic> defaultSettings = {
    'language': 'en',
    'theme': 'System',
    'notifications': true,
    'locationServices': true,
    'biometricAuth': false,
    'autoLogin': false,
    'darkMode': false,
  };
}
