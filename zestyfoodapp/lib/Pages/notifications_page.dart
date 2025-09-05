import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  bool _orderNotifications = true;
  bool _promoNotifications = true;
  bool _appUpdates = false;
  bool _newRestaurants = true;
  bool _specialOffers = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.orange,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Notification Settings'),
              _buildNotificationTile(
                icon: Icons.shopping_bag_outlined,
                title: 'Order Updates',
                subtitle: 'Get updates about your food orders',
                value: _orderNotifications,
                onChanged: (value) {
                  setState(() {
                    _orderNotifications = value;
                  });
                },
              ),
              _buildNotificationTile(
                icon: Icons.local_offer_outlined,
                title: 'Promotions & Discounts',
                subtitle: 'Receive special offers and discounts',
                value: _promoNotifications,
                onChanged: (value) {
                  setState(() {
                    _promoNotifications = value;
                  });
                },
              ),
              _buildNotificationTile(
                icon: Icons.new_releases_outlined,
                title: 'New Restaurants',
                subtitle: 'Be notified when new restaurants are added',
                value: _newRestaurants,
                onChanged: (value) {
                  setState(() {
                    _newRestaurants = value;
                  });
                },
              ),
              _buildNotificationTile(
                icon: Icons.star_outline,
                title: 'Special Offers',
                subtitle: 'Exclusive deals for you',
                value: _specialOffers,
                onChanged: (value) {
                  setState(() {
                    _specialOffers = value;
                  });
                },
              ),
              _buildNotificationTile(
                icon: Icons.system_update_outlined,
                title: 'App Updates',
                subtitle: 'Get notified about new app features',
                value: _appUpdates,
                onChanged: (value) {
                  setState(() {
                    _appUpdates = value;
                  });
                },
              ),

              const SizedBox(height: 20),
              _buildSectionTitle('Notification Preferences'),
              _buildPreferenceTile(
                icon: Icons.notifications_active_outlined,
                title: 'Sound',
                value: true,
                onChanged: (value) {
                  _showComingSoonSnackbar(context);
                },
              ),
              _buildPreferenceTile(
                icon: Icons.vibration_outlined,
                title: 'Vibration',
                value: true,
                onChanged: (value) {
                  _showComingSoonSnackbar(context);
                },
              ),
              _buildPreferenceTile(
                icon: Icons.brightness_high_outlined,
                title: 'Popup Notifications',
                value: false,
                onChanged: (value) {
                  _showComingSoonSnackbar(context);
                },
              ),

              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Notification preferences saved!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                  child: const Text(
                    'Save Settings',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildNotificationTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.orange),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
        ),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.orange,
        ),
      ),
    );
  }

  Widget _buildPreferenceTile({
    required IconData icon,
    required String title,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.orange),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.orange,
        ),
      ),
    );
  }

  void _showComingSoonSnackbar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('This feature is coming soon!'),
        backgroundColor: Colors.orange,
      ),
    );
  }
}
