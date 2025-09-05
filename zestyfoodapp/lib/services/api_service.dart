import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  // Base URL
  static const String _baseUrl = AppConstants.baseUrl;
  
  // Headers
  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // Get headers with authentication
  static Map<String, String> _getAuthHeaders(String token) {
    final headers = Map<String, String>.from(_headers);
    headers['Authorization'] = 'Bearer $token';
    return headers;
  }

  // Generic GET request
  static Future<Map<String, dynamic>> get(
    String endpoint, {
    String? token,
    Map<String, String>? queryParams,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl$endpoint').replace(queryParameters: queryParams);
      final response = await http.get(
        uri,
        headers: token != null ? _getAuthHeaders(token) : _headers,
      );

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Generic POST request
  static Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? body,
    String? token,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl$endpoint');
      final response = await http.post(
        uri,
        headers: token != null ? _getAuthHeaders(token) : _headers,
        body: body != null ? json.encode(body) : null,
      );

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Generic PUT request
  static Future<Map<String, dynamic>> put(
    String endpoint, {
    Map<String, dynamic>? body,
    String? token,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl$endpoint');
      final response = await http.put(
        uri,
        headers: token != null ? _getAuthHeaders(token) : _headers,
        body: body != null ? json.encode(body) : null,
      );

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Generic DELETE request
  static Future<Map<String, dynamic>> delete(
    String endpoint, {
    String? token,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl$endpoint');
      final response = await http.delete(
        uri,
        headers: token != null ? _getAuthHeaders(token) : _headers,
      );

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Handle response
  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      try {
        return json.decode(response.body);
      } catch (e) {
        return {'success': true, 'data': response.body};
      }
    } else {
      throw HttpException(
        response.statusCode,
        response.body,
        response.reasonPhrase,
      );
    }
  }

  // Handle errors
  static Exception _handleError(dynamic error) {
    if (error is HttpException) {
      return error;
    } else if (error.toString().contains('SocketException')) {
      return HttpException(0, AppConstants.networkError, 'Network Error');
    } else {
      return HttpException(0, AppConstants.unknownError, 'Unknown Error');
    }
  }

  // Specific API methods

  // Authentication
  static Future<Map<String, dynamic>> login(String email, String password) async {
    return await post(
      AppConstants.loginEndpoint,
      body: {
        'email': email,
        'password': password,
      },
    );
  }

  static Future<Map<String, dynamic>> register(Map<String, dynamic> userData) async {
    return await post(
      AppConstants.registerEndpoint,
      body: userData,
    );
  }

  static Future<Map<String, dynamic>> forgotPassword(String email) async {
    return await post(
      '/auth/forgot-password',
      body: {'email': email},
    );
  }

  static Future<Map<String, dynamic>> resetPassword(String token, String newPassword) async {
    return await post(
      '/auth/reset-password',
      body: {
        'token': token,
        'password': newPassword,
      },
    );
  }

  // User Profile
  static Future<Map<String, dynamic>> getUserProfile(String token) async {
    return await get(AppConstants.profileEndpoint, token: token);
  }

  static Future<Map<String, dynamic>> updateUserProfile(
    String token,
    Map<String, dynamic> profileData,
  ) async {
    return await put(
      AppConstants.profileEndpoint,
      body: profileData,
      token: token,
    );
  }

  // Meals
  static Future<Map<String, dynamic>> getMeals({
    String? category,
    String? search,
    int? page,
    int? limit,
  }) async {
    final queryParams = <String, String>{};
    if (category != null) queryParams['category'] = category;
    if (search != null) queryParams['search'] = search;
    if (page != null) queryParams['page'] = page.toString();
    if (limit != null) queryParams['limit'] = limit.toString();

    return await get(
      AppConstants.mealsEndpoint,
      queryParams: queryParams,
    );
  }

  static Future<Map<String, dynamic>> getMealById(String mealId) async {
    return await get('${AppConstants.mealsEndpoint}/$mealId');
  }

  // Orders
  static Future<Map<String, dynamic>> createOrder(
    String token,
    Map<String, dynamic> orderData,
  ) async {
    return await post(
      AppConstants.ordersEndpoint,
      body: orderData,
      token: token,
    );
  }

  static Future<Map<String, dynamic>> getUserOrders(String token) async {
    return await get(AppConstants.ordersEndpoint, token: token);
  }

  static Future<Map<String, dynamic>> getOrderById(String token, String orderId) async {
    return await get(
      '${AppConstants.ordersEndpoint}/$orderId',
      token: token,
    );
  }

  static Future<Map<String, dynamic>> cancelOrder(String token, String orderId) async {
    return await put(
      '${AppConstants.ordersEndpoint}/$orderId/cancel',
      token: token,
    );
  }

  // Cart
  static Future<Map<String, dynamic>> getCart(String token) async {
    return await get('/cart', token: token);
  }

  static Future<Map<String, dynamic>> addToCart(
    String token,
    Map<String, dynamic> cartItem,
  ) async {
    return await post('/cart/add', body: cartItem, token: token);
  }

  static Future<Map<String, dynamic>> updateCartItem(
    String token,
    String itemId,
    int quantity,
  ) async {
    return await put(
      '/cart/$itemId',
      body: {'quantity': quantity},
      token: token,
    );
  }

  static Future<Map<String, dynamic>> removeFromCart(
    String token,
    String itemId,
  ) async {
    return await delete('/cart/$itemId', token: token);
  }

  static Future<Map<String, dynamic>> clearCart(String token) async {
    return await delete('/cart', token: token);
  }

  // Favourites
  static Future<Map<String, dynamic>> getFavourites(String token) async {
    return await get('/favourites', token: token);
  }

  static Future<Map<String, dynamic>> addToFavourites(
    String token,
    String mealId,
  ) async {
    return await post('/favourites', body: {'meal_id': mealId}, token: token);
  }

  static Future<Map<String, dynamic>> removeFromFavourites(
    String token,
    String mealId,
  ) async {
    return await delete('/favourites/$mealId', token: token);
  }

  // Donations
  static Future<Map<String, dynamic>> createDonation(
    Map<String, dynamic> donationData,
  ) async {
    return await post('/donations', body: donationData);
  }

  static Future<Map<String, dynamic>> getDonations() async {
    return await get('/donations');
  }

  // Search
  static Future<Map<String, dynamic>> searchMeals(String query) async {
    return await get('/search', queryParams: {'q': query});
  }

  // Notifications
  static Future<Map<String, dynamic>> getNotifications(String token) async {
    return await get('/notifications', token: token);
  }

  static Future<Map<String, dynamic>> markNotificationAsRead(
    String token,
    String notificationId,
  ) async {
    return await put(
      '/notifications/$notificationId/read',
      token: token,
    );
  }

  // Rewards
  static Future<Map<String, dynamic>> getUserRewards(String token) async {
    return await get('/rewards', token: token);
  }

  static Future<Map<String, dynamic>> redeemReward(
    String token,
    String rewardId,
  ) async {
    return await post(
      '/rewards/$rewardId/redeem',
      token: token,
    );
  }
}

// Custom HTTP Exception
class HttpException implements Exception {
  final int statusCode;
  final String message;
  final String? reason;

  HttpException(this.statusCode, this.message, [this.reason]);

  @override
  String toString() {
    return 'HttpException: $statusCode - $message${reason != null ? ' ($reason)' : ''}';
  }
}
