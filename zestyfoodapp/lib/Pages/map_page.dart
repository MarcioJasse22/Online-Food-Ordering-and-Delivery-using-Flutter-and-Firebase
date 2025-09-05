import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:geocoding_platform_interface/src/models/location.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart' as loc;
import 'package:geocoding/geocoding.dart' hide Location;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class DeliveryAddress extends StatefulWidget {
  const DeliveryAddress({super.key});

  @override
  State<DeliveryAddress> createState() => _DeliveryAddressState();
}

class _DeliveryAddressState extends State<DeliveryAddress> with SingleTickerProviderStateMixin {
  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();
  late AnimationController _animationController;
  late Animation<double> _fabAnimation;
  late Animation<double> _pulseAnimation;
  bool _mapReady = false;
  bool _isLoading = true;
  bool _isSearching = false;
  bool _locationPermissionDenied = false;
  LatLng? _currentLatLng;
  LatLng? _selectedLocation;
  String? _selectedAddress;

  // Correct coordinates for Rajkot, Gujarat, India
  static const LatLng _defaultLocation = LatLng(22.308155, 70.800705);

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fabAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.repeat(reverse: true);
    _initializeMap();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _initializeMap() async {
    loc.Location location = loc.Location();
    try {
      bool serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled && !kIsWeb) {
        serviceEnabled = await location.requestService();
        if (!serviceEnabled) {
          throw Exception('Location service is not enabled.');
        }
      }

      loc.PermissionStatus permissionGranted = await location.hasPermission();
      if (permissionGranted == loc.PermissionStatus.denied) {
        permissionGranted = await location.requestPermission();
        if (permissionGranted != loc.PermissionStatus.granted) {
          throw Exception('Location permission denied.');
        }
      }

      loc.LocationData locationData = await location.getLocation();
      if (mounted && locationData.latitude != null && locationData.longitude != null) {
        setState(() {
          _currentLatLng = LatLng(locationData.latitude!, locationData.longitude!);
          _isLoading = false;
          _locationPermissionDenied = false;
        });
        if (_mapReady && _currentLatLng != null) {
          _mapController.move(_currentLatLng!, 15.0);
        }
        _showSnackBar('📍 Current location found!', isSuccess: true);
      }
    } catch (e) {
      debugPrint('Error getting current location: $e');
      setState(() {
        _currentLatLng = _defaultLocation;
        _isLoading = false;
        _locationPermissionDenied = true;
      });
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          _defaultLocation.latitude,
          _defaultLocation.longitude,
        );
        if (placemarks.isNotEmpty && mounted) {
          _showSnackBar(
            '📍 Using default location: ${placemarks[0].locality ?? 'Rajkot'}, ${placemarks[0].administrativeArea ?? 'Gujarat'}',
          );
        } else {
          _showSnackBar('📍 Using default location: Rajkot, Gujarat');
        }
      } catch (e) {
        debugPrint('Error reverse geocoding default location: $e');
        _showSnackBar('📍 Using default location: Rajkot, Gujarat');
      }
    }
  }

  Future<void> _fetchCurrentLocation() async {
    try {
      loc.Location location = loc.Location();
      bool serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled && !kIsWeb) {
        serviceEnabled = await location.requestService();
        if (!serviceEnabled) {
          _handleLocationError('Location service is not enabled.');
          return;
        }
      }

      loc.PermissionStatus permissionGranted = await location.hasPermission();
      if (permissionGranted == loc.PermissionStatus.denied) {
        permissionGranted = await location.requestPermission();
        if (permissionGranted != loc.PermissionStatus.granted) {
          _handleLocationError('Location permission denied.');
          return;
        }
      }

      loc.LocationData locationData = await location.getLocation();
      if (mounted && locationData.latitude != null && locationData.longitude != null) {
        setState(() {
          _currentLatLng = LatLng(locationData.latitude!, locationData.longitude!);
          _isLoading = false;
          _locationPermissionDenied = false;
        });
        if (_mapReady && _currentLatLng != null) {
          _mapController.move(_currentLatLng!, 15.0);
        }
        _showSnackBar('📍 Current location found!', isSuccess: true);
      }
    } catch (e) {
      debugPrint('Error getting current location: $e');
      _handleLocationError('Unable to get current location. Using default location.');
    }
  }

  void _handleLocationError(String message) {
    if (mounted) {
      setState(() {
        _currentLatLng = _defaultLocation;
        _isLoading = false;
        _locationPermissionDenied = true;
      });
      try {
        placemarkFromCoordinates(
          _defaultLocation.latitude,
          _defaultLocation.longitude,
        ).then((placemarks) {
          if (placemarks.isNotEmpty && mounted) {
            _showSnackBar(
              '$message: ${placemarks[0].locality ?? 'Rajkot'}, ${placemarks[0].administrativeArea ?? 'Gujarat'}',
            );
          } else {
            _showSnackBar('$message: Rajkot, Gujarat');
          }
        });
      } catch (e) {
        debugPrint('Error reverse geocoding default location: $e');
        _showSnackBar('$message: Rajkot, Gujarat');
      }
    }
  }

  void _showSnackBar(String message, {bool isSuccess = false}) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                isSuccess ? Icons.check_circle : Icons.info,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  message,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: isSuccess ? Colors.green.shade600 : Colors.orange.shade700,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 8,
          margin: const EdgeInsets.all(16),
        ),
      );
    }
  }

  Future<void> _searchLocation() async {
    String query = _searchController.text.trim();
    if (query.isEmpty) {
      _showSnackBar('🚫 Please enter a location to search.');
      return;
    }

    setState(() => _isSearching = true);

    try {
      List<Location> locations = [];

      // Strategy 1: Search with Rajkot context first
      try {
        locations = await locationFromAddress('$query, Rajkot, Gujarat, India');
        debugPrint('Search strategy 1 - Rajkot context: Found ${locations.length} results for "$query, Rajkot, Gujarat, India"');
      } catch (e) {
        debugPrint('Strategy 1 failed: $e');
      }

      // Strategy 2: Try Gujarat context
      if (locations.isEmpty && !query.toLowerCase().contains('gujarat')) {
        try {
          locations = await locationFromAddress('$query, Gujarat, India');
          debugPrint('Strategy 2 - Gujarat context: Found ${locations.length} results for "$query, Gujarat, India"');
        } catch (e) {
          debugPrint('Strategy 2 failed: $e');
        }
      }

      // Strategy 3: Try India context
      if (locations.isEmpty && !query.toLowerCase().contains('india')) {
        try {
          locations = await locationFromAddress('$query, India');
          debugPrint('Strategy 3 - India context: Found ${locations.length} results for "$query, India"');
        } catch (e) {
          debugPrint('Strategy 3 failed: $e');
        }
      }

      // Strategy 4: Direct search
      if (locations.isEmpty) {
        try {
          locations = await locationFromAddress(query);
          debugPrint('Strategy 4 - Direct search: Found ${locations.length} results for "$query"');
        } catch (e) {
          debugPrint('Strategy 4 failed: $e');
        }
      }

      // Strategy 5: Nominatim API fallback (non-web only)
      if (locations.isEmpty && !kIsWeb) {
        try {
          final nominatimUrl = 'https://nominatim.openstreetmap.org/search?format=json&q=${Uri.encodeQueryComponent('$query, Rajkot, Gujarat, India')}';
          final response = await http.get(
            Uri.parse(nominatimUrl),
            headers: {'User-Agent': 'ZestyFoodApp/1.0 (com.example.zestyfoodapp)'},
          );
          if (response.statusCode == 200) {
            final results = jsonDecode(response.body) as List<dynamic>;
            debugPrint('Nominatim API: Found ${results.length} results for "$query, Rajkot, Gujarat, India"');
            if (results.isNotEmpty) {
              final result = results[0];
              locations = [
                Location(
                  latitude: double.parse(result['lat'] as String),
                  longitude: double.parse(result['lon'] as String),
                  timestamp: DateTime.now(),
                ),
              ];
            }
          } else {
            debugPrint('Nominatim API failed: Status ${response.statusCode}');
          }
        } catch (e) {
          debugPrint('Nominatim API error: $e');
        }
      }

      if (locations.isNotEmpty && _mapReady && mounted) {
        final newLocation = LatLng(locations[0].latitude, locations[0].longitude);
        setState(() {
          _selectedLocation = newLocation;
        });
        _mapController.move(newLocation, 16.0);
        _showSnackBar('🔍 Found $query!', isSuccess: true);
        _searchController.clear();
        _showLocationDialog(newLocation);
      } else {
        _showSnackBar('🚫 Couldn\'t find "$query". Try "Ratanpar, Rajkot" or "Guaridad, Rajkot".');
      }
    } catch (e) {
      debugPrint('Search error: $e');
      _showSnackBar('🚫 Search failed. Check your internet and try again.');
    } finally {
      if (mounted) {
        setState(() => _isSearching = false);
      }
    }
  }

  void _onMapTap(LatLng latLng) {
    setState(() {
      _selectedLocation = latLng;
    });
    _showLocationDialog(latLng);
  }

  Future<void> _showLocationDialog(LatLng location) async {
    String address = 'Fetching address...';
    String? street, subLocality, postalCode;
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );
      if (placemarks.isNotEmpty) {
        final placemark = placemarks[0];
        address = _formatAddress(placemark);
        street = placemark.street;
        subLocality = placemark.subLocality;
        postalCode = placemark.postalCode;
      } else {
        address = 'Unknown location';
      }
    } catch (e) {
      debugPrint('Error reverse geocoding: $e');
      address = 'Unknown location';
    }

    if (mounted) {
      showDialog(
        context: context,
        barrierDismissible: true,
        builder: (BuildContext context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 16,
            backgroundColor: Colors.transparent,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white,
                    Colors.grey.shade50,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    spreadRadius: 0,
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.orange.shade400, Colors.red.shade400],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.place, color: Colors.white, size: 24),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Delivery Location',
                            style: GoogleFonts.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildAddressRow(Icons.location_city, 'Address', address),
                          if (street != null && street.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            _buildAddressRow(Icons.route, 'Street', street),
                          ],
                          if (subLocality != null && subLocality.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            _buildAddressRow(Icons.location_on, 'Area', subLocality),
                          ],
                          if (postalCode != null && postalCode.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            _buildAddressRow(Icons.markunread_mailbox, 'Postal Code', postalCode),
                          ],
                          const SizedBox(height: 8),
                          _buildAddressRow(Icons.gps_fixed, 'Coordinates',
                              '${location.latitude.toStringAsFixed(5)}, ${location.longitude.toStringAsFixed(5)}'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.green.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.delivery_dining, color: Colors.green.shade700, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Confirm this as your delivery address?',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.green.shade800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(color: Colors.grey.shade300),
                              ),
                            ),
                            child: Text(
                              'Cancel',
                              style: GoogleFonts.inter(
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                              setState(() {
                                _selectedAddress = address;
                              });
                              _confirmAddress(location);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange.shade600,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.check_circle, size: 18),
                                const SizedBox(width: 8),
                                Text(
                                  'Confirm Address',
                                  style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    }
  }

  Widget _buildAddressRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade600),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              text: '$label: ',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
              children: [
                TextSpan(
                  text: value,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey.shade800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatAddress(Placemark placemark) {
    List<String> addressParts = [];
    if (placemark.subLocality != null && placemark.subLocality!.isNotEmpty) {
      addressParts.add(placemark.subLocality!);
    }
    if (placemark.locality != null && placemark.locality!.isNotEmpty) {
      addressParts.add(placemark.locality!);
    }
    if (placemark.administrativeArea != null && placemark.administrativeArea!.isNotEmpty) {
      addressParts.add(placemark.administrativeArea!);
    }
    if (placemark.country != null && placemark.country!.isNotEmpty) {
      addressParts.add(placemark.country!);
    }
    return addressParts.isNotEmpty ? addressParts.join(', ') : 'Unknown location';
  }

  Future<void> _confirmAddress(LatLng location) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble('delivery_lat', location.latitude);
      await prefs.setDouble('delivery_lng', location.longitude);
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          location.latitude,
          location.longitude,
        );
        if (placemarks.isNotEmpty) {
          String address = _formatAddress(placemarks[0]);
          await prefs.setString('delivery_address', address);
          _showSnackBar('✅ Delivery address saved: $address', isSuccess: true);
        } else {
          _showSnackBar('✅ Address confirmed!', isSuccess: true);
        }
      } catch (e) {
        debugPrint('Error reverse geocoding for confirm: $e');
        _showSnackBar('✅ Address confirmed!', isSuccess: true);
      }
    } catch (e) {
      debugPrint('Error saving address: $e');
      _showSnackBar('🚫 Error saving address. Please try again.');
    }
  }

  Future<void> _moveToCurrentLocation() async {
    if (_currentLatLng != null && !_locationPermissionDenied) {
      _mapController.move(_currentLatLng!, 16.0);
      return;
    }
    setState(() => _isLoading = true);
    await _fetchCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.orange.shade50, Colors.white],
          ),
        ),
        child: SafeArea(
          child: _isLoading
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.orange.shade400, Colors.red.shade400],
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orange.shade200.withOpacity(0.6),
                              spreadRadius: 4,
                              blurRadius: 15,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.location_searching,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Finding your location...',
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Setting up the perfect delivery experience',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(8, 8, 16, 16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.orange.shade600, Colors.red.shade400],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            spreadRadius: 0,
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                                onPressed: () => Navigator.of(context).pop(),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Select Delivery Location',
                                      style: GoogleFonts.inter(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      'Choose where you want your order delivered',
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        color: Colors.white.withOpacity(0.9),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: IconButton(
                                  icon: const Icon(Icons.gps_fixed, color: Colors.white, size: 20),
                                  onPressed: _mapReady && !_isLoading ? _moveToCurrentLocation : null,
                                  tooltip: 'Get current location',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  spreadRadius: 0,
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: TextField(
                              controller: _searchController,
                              decoration: InputDecoration(
                                hintText: 'Try: "Ratanpar, Rajkot", "Guaridad, Rajkot"',
                                hintStyle: GoogleFonts.inter(
                                  color: Colors.grey.shade400,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 13,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.all(16),
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Icon(Icons.search, color: Colors.grey.shade400, size: 20),
                                ),
                                suffixIcon: _isSearching
                                    ? Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.orange.shade600,
                                          ),
                                        ),
                                      )
                                    : IconButton(
                                        icon: Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [Colors.orange.shade500, Colors.red.shade400],
                                            ),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: const Icon(Icons.search, color: Colors.white, size: 16),
                                        ),
                                        onPressed: _isSearching ? null : _searchLocation,
                                      ),
                              ),
                              style: GoogleFonts.inter(
                                color: Colors.grey.shade800,
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                              onSubmitted: (_) => _searchLocation(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_locationPermissionDenied)
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.all(16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.blue.shade50, Colors.blue.shade100],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.blue.shade200),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade600,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(Icons.touch_app, color: Colors.white, size: 16),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Tap anywhere on the map',
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.blue.shade800,
                                    ),
                                  ),
                                  Text(
                                    'Select your exact delivery location',
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      color: Colors.blue.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              spreadRadius: 0,
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: FlutterMap(
                            mapController: _mapController,
                            options: MapOptions(
                              initialCenter: _currentLatLng ?? _defaultLocation,
                              initialZoom: 15.0,
                              onMapReady: () {
                                setState(() {
                                  _mapReady = true;
                                });
                                debugPrint('Map ready, centered at: ${_currentLatLng ?? _defaultLocation}');
                                if (_currentLatLng != null) {
                                  _mapController.move(_currentLatLng!, 15.0);
                                }
                              },
                              onTap: (tapPosition, point) => _onMapTap(point),
                            ),
                            children: [
                              TileLayer(
                                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                userAgentPackageName: 'com.example.zestyfoodapp',
                                maxZoom: 19,
                              ),
                              if (_currentLatLng != null && !_locationPermissionDenied)
                                CurrentLocationLayer(
                                  style: LocationMarkerStyle(
                                    marker: Container(
                                      width: 20,
                                      height: 20,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [Colors.blue.shade400, Colors.blue.shade700],
                                        ),
                                        shape: BoxShape.circle,
                                        border: Border.all(color: Colors.white, width: 3),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.blue.withOpacity(0.3),
                                            spreadRadius: 4,
                                            blurRadius: 8,
                                          ),
                                        ],
                                      ),
                                      child: const Icon(
                                        Icons.my_location,
                                        color: Colors.white,
                                        size: 12,
                                      ),
                                    ),
                                    accuracyCircleColor: Colors.blue.withOpacity(0.1),
                                    headingSectorColor: Colors.blue.withOpacity(0.8),
                                  ),
                                ),
                              if (_selectedLocation != null)
                                MarkerLayer(
                                  markers: [
                                    Marker(
                                      point: _selectedLocation!,
                                      width: 60,
                                      height: 60,
                                      child: ScaleTransition(
                                        scale: _pulseAnimation,
                                        child: Column(
                                          children: [
                                            Container(
                                              width: 48,
                                              height: 48,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter,
                                                  colors: [Colors.red.shade400, Colors.red.shade700],
                                                ),
                                                shape: BoxShape.circle,
                                                border: Border.all(color: Colors.white, width: 3),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.red.withOpacity(0.4),
                                                    spreadRadius: 2,
                                                    blurRadius: 12,
                                                    offset: const Offset(0, 4),
                                                  ),
                                                ],
                                              ),
                                              child: const Icon(
                                                Icons.restaurant,
                                                color: Colors.white,
                                                size: 24,
                                              ),
                                            ),
                                            Container(
                                              width: 2,
                                              height: 8,
                                              color: Colors.red.shade600,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (_selectedAddress != null)
                      Container(
                        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.green.shade50, Colors.green.shade100],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.green.shade200),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.green.withOpacity(0.1),
                              spreadRadius: 0,
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.green.shade600,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(Icons.check_circle, color: Colors.white, size: 16),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Delivery Address Selected',
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green.shade800,
                                    ),
                                  ),
                                  Text(
                                    _selectedAddress!,
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      color: Colors.green.shade600,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
        ),
      ),
      floatingActionButton: _selectedLocation != null
          ? Container(
              margin: const EdgeInsets.only(bottom: 16),
              child: ScaleTransition(
                scale: _fabAnimation,
                child: FloatingActionButton.extended(
                  onPressed: () {
                    _confirmAddress(_selectedLocation!);
                  },
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.orange.shade600,
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: Colors.orange.shade200),
                  ),
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.orange.shade500, Colors.red.shade400],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.delivery_dining, color: Colors.white, size: 16),
                  ),
                  label: Text(
                    'Confirm & Continue',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange.shade700,
                    ),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}