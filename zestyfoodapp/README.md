# Zesty Foods - Food Delivery App

A modern and feature-rich food delivery application built with Flutter, designed to provide users with a seamless food ordering experience.

## 🚀 Features

- **User Authentication**: Secure login and registration system
- **Food Catalog**: Browse meals by category with detailed information
- **Shopping Cart**: Add, remove, and manage cart items
- **Order Management**: Track orders from placement to delivery
- **Payment Integration**: Multiple payment methods including Razorpay
- **Location Services**: Real-time location tracking and delivery
- **Favorites**: Save and manage favorite meals
- **Search & Filters**: Advanced search with category and price filters
- **Notifications**: Real-time order updates and promotions
- **Multi-language Support**: Support for multiple Indian languages
- **Dark/Light Theme**: Customizable app appearance
- **Donation System**: Built-in charity donation features
- **Rewards Program**: Earn points and redeem rewards

## 🛠️ Tech Stack

- **Frontend**: Flutter 3.8.1+
- **State Management**: Provider
- **HTTP Client**: http package
- **Local Storage**: SharedPreferences
- **Maps**: flutter_map with location services
- **Payment**: Razorpay integration
- **UI Components**: Material Design 3
- **Fonts**: Google Fonts (Poppins)
- **Icons**: Font Awesome Flutter

## 📱 Screenshots

[Add screenshots here]

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.8.1 or higher
- Dart SDK 3.0.0 or higher
- Android Studio / VS Code
- Android SDK (for Android development)
- Xcode (for iOS development, macOS only)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/zestyfoodapp.git
   cd zestyfoodapp
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure environment variables**
   - Copy `env.example` to `.env`
   - Update the values with your actual API keys and configuration

4. **Run the app**
   ```bash
   flutter run
   ```

### Environment Configuration

Create a `.env` file in the root directory with the following variables:

```env
# API Configuration
API_BASE_URL=https://api.zestyfoods.com
API_KEY=your_api_key_here

# Payment Configuration
RAZORPAY_KEY_ID=your_razorpay_key_id
RAZORPAY_KEY_SECRET=your_razorpay_secret

# Maps Configuration
GOOGLE_MAPS_API_KEY=your_google_maps_api_key

# App Configuration
APP_NAME=Zesty Foods
APP_VERSION=1.0.0
ENVIRONMENT=development
```

## 📁 Project Structure

```
lib/
├── constants/          # App constants and configuration
│   └── app_constants.dart
├── config/            # App configuration
│   └── app_config.dart
├── routes/            # Route management
│   └── app_routes.dart
├── services/          # API services and external integrations
│   └── api_service.dart
├── utils/             # Utility functions and helpers
│   └── validation_utils.dart
├── theme/             # App theming and styling
│   └── app_theme.dart
├── model/             # Data models
│   ├── donation_model.dart
│   └── onboard_content.dart
├── data/              # Static data and mock data
│   └── meals_data.dart
├── Pages/             # App screens and pages
│   ├── auth_wrapper.dart
│   ├── login.dart
│   ├── signup.dart
│   ├── home.dart
│   ├── cart_page.dart
│   ├── orders_page.dart
│   ├── profile_page.dart
│   └── ... (other pages)
├── widget/            # Reusable widgets
│   └── content_model.dart
└── main.dart          # App entry point
```

## 🔧 Configuration

### API Configuration

Update the API endpoints in `lib/constants/app_constants.dart`:

```dart
static const String baseUrl = 'https://your-api-domain.com';
```

### Payment Configuration

Configure Razorpay in `lib/config/app_config.dart`:

```dart
static const String razorpayKeyId = 'your_razorpay_key_id';
static const String razorpayKeySecret = 'your_razorpay_secret';
```

### Maps Configuration

Add your Google Maps API key in `lib/config/app_config.dart`:

```dart
static const String googleMapsApiKey = 'your_google_maps_api_key';
```

## 📱 Building for Production

### Android

1. **Generate keystore**
   ```bash
   keytool -genkey -v -keystore android/app/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```

2. **Configure signing in `android/app/build.gradle`**
   ```gradle
   android {
       signingConfigs {
           release {
               keyAlias 'upload'
               keyPassword 'your_key_password'
               storeFile file('upload-keystore.jks')
               storePassword 'your_store_password'
           }
       }
   }
   ```

3. **Build APK**
   ```bash
   flutter build apk --release
   ```

### iOS

1. **Configure signing in Xcode**
2. **Build for release**
   ```bash
   flutter build ios --release
   ```

## 🧪 Testing

Run tests using:

```bash
# Unit tests
flutter test

# Widget tests
flutter test test/widget_test.dart

# Integration tests
flutter test integration_test/
```

## 📦 Dependencies

Key dependencies used in this project:

- `flutter`: Core Flutter framework
- `provider`: State management
- `http`: HTTP client for API calls
- `shared_preferences`: Local storage
- `flutter_map`: Maps integration
- `location`: Location services
- `geocoding`: Address geocoding
- `razorpay_flutter`: Payment integration
- `google_fonts`: Custom fonts
- `qr_flutter`: QR code generation

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

If you encounter any issues or have questions:

- Create an issue in the GitHub repository
- Contact the development team
- Check the documentation

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- All contributors and maintainers
- Open source community for the packages used

## 📊 Project Status

- **Current Version**: 1.0.0
- **Status**: Development
- **Last Updated**: [Current Date]

---

**Made with ❤️ by the Zesty Foods Team**
