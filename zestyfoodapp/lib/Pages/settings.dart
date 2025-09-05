import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _smsNotifications = false;
  bool _darkMode = false;
  bool _locationTracking = true;
  bool _autoReorder = false;
  String _deliveryRange = 'Standard (5km)';
  String _defaultPayment = 'Credit Card';

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    IconData? icon,
    Color? iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: SwitchListTile(
        contentPadding: const EdgeInsets.all(16),
        secondary: icon != null
            ? Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: (iconColor ?? Colors.orange).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: iconColor ?? Colors.orange.shade600,
                  size: 24,
                ),
              )
            : null,
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
        ),
        value: value,
        onChanged: onChanged,
        activeColor: Colors.orange,
      ),
    );
  }

  Widget _buildDropdownTile({
    required String title,
    required String subtitle,
    required String value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
    IconData? icon,
    Color? iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
        contentPadding: const EdgeInsets.all(16),
        leading: icon != null
            ? Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: (iconColor ?? Colors.orange).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: iconColor ?? Colors.orange.shade600,
                  size: 24,
                ),
              )
            : null,
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              subtitle,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
            const SizedBox(height: 8),
            DropdownButton<String>(
              value: value,
              isExpanded: true,
              underline: Container(),
              style: TextStyle(
                color: Colors.orange.shade600,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              items: options.map((String option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Text(option),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionTile({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required IconData icon,
    Color? iconColor,
    Color? textColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: (iconColor ?? Colors.orange).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: iconColor ?? Colors.orange.shade600,
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: textColor ?? Colors.black,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: Colors.grey.shade400,
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.orange,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Notifications Section
              _buildSectionTitle('Notifications'),
              _buildSwitchTile(
                title: 'Push Notifications',
                subtitle: 'Receive push notifications for order updates',
                value: _pushNotifications,
                onChanged: (value) =>
                    setState(() => _pushNotifications = value),
                icon: Icons.notifications_outlined,
                iconColor: Colors.blue.shade600,
              ),
              _buildSwitchTile(
                title: 'Email Notifications',
                subtitle: 'Receive promotional emails and order confirmations',
                value: _emailNotifications,
                onChanged: (value) =>
                    setState(() => _emailNotifications = value),
                icon: Icons.email_outlined,
                iconColor: Colors.green.shade600,
              ),
              _buildSwitchTile(
                title: 'SMS Notifications',
                subtitle: 'Receive text messages for important updates',
                value: _smsNotifications,
                onChanged: (value) => setState(() => _smsNotifications = value),
                icon: Icons.sms_outlined,
                iconColor: Colors.purple.shade600,
              ),

              // App Preferences
              _buildSectionTitle('App Preferences'),
              _buildSwitchTile(
                title: 'Dark Mode',
                subtitle: 'Enable dark theme for better night viewing',
                value: _darkMode,
                onChanged: (value) => setState(() => _darkMode = value),
                icon: Icons.dark_mode_outlined,
                iconColor: Colors.indigo.shade600,
              ),
              _buildSwitchTile(
                title: 'Location Tracking',
                subtitle:
                    'Allow app to access your location for better recommendations',
                value: _locationTracking,
                onChanged: (value) => setState(() => _locationTracking = value),
                icon: Icons.location_on_outlined,
                iconColor: Colors.red.shade600,
              ),
              _buildSwitchTile(
                title: 'Auto Reorder',
                subtitle:
                    'Automatically suggest reordering your frequent items',
                value: _autoReorder,
                onChanged: (value) => setState(() => _autoReorder = value),
                icon: Icons.replay_outlined,
                iconColor: Colors.teal.shade600,
              ),

              // Delivery Preferences
              _buildSectionTitle('Delivery Preferences'),
              _buildDropdownTile(
                title: 'Delivery Range',
                subtitle: 'Maximum distance for restaurant search',
                value: _deliveryRange,
                options: [
                  'Short (2km)',
                  'Standard (5km)',
                  'Extended (10km)',
                  'Maximum (15km)',
                ],
                onChanged: (value) => setState(() => _deliveryRange = value!),
                icon: Icons.local_shipping_outlined,
                iconColor: Colors.orange.shade600,
              ),
              _buildDropdownTile(
                title: 'Default Payment Method',
                subtitle: 'Your preferred payment option',
                value: _defaultPayment,
                options: [
                  'Credit Card',
                  'Debit Card',
                  'Digital Wallet',
                  'Cash on Delivery',
                ],
                onChanged: (value) => setState(() => _defaultPayment = value!),
                icon: Icons.payment_outlined,
                iconColor: Colors.green.shade600,
              ),

              // Account Actions
              _buildSectionTitle('Account Actions'),
              _buildActionTile(
                title: 'Clear Cache',
                subtitle: 'Clear app cache and temporary files',
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Clear Cache'),
                      content: const Text(
                        'This will clear all cached data. Continue?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Cache cleared successfully!'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          },
                          child: const Text('Clear'),
                        ),
                      ],
                    ),
                  );
                },
                icon: Icons.cleaning_services_outlined,
                iconColor: Colors.blue.shade600,
              ),
              _buildActionTile(
                title: 'Reset Preferences',
                subtitle: 'Reset all settings to default values',
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Reset Preferences'),
                      content: const Text(
                        'This will reset all settings to their default values. Continue?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              _pushNotifications = true;
                              _emailNotifications = true;
                              _smsNotifications = false;
                              _darkMode = false;
                              _locationTracking = true;
                              _autoReorder = false;
                              _deliveryRange = 'Standard (5km)';
                              _defaultPayment = 'Credit Card';
                            });
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Settings reset to default!'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          },
                          child: const Text('Reset'),
                        ),
                      ],
                    ),
                  );
                },
                icon: Icons.restore_outlined,
                iconColor: Colors.orange.shade600,
              ),
              _buildActionTile(
                title: 'Delete Account',
                subtitle: 'Permanently delete your account and data',
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Delete Account'),
                      content: const Text(
                        'This action cannot be undone. All your data will be permanently deleted. Are you sure?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Account deletion request submitted. You will receive an email confirmation.',
                                ),
                                backgroundColor: Colors.red,
                                duration: Duration(seconds: 4),
                              ),
                            );
                          },
                          child: const Text(
                            'Delete',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                icon: Icons.delete_outline,
                iconColor: Colors.red.shade600,
                textColor: Colors.red.shade600,
              ),

              const SizedBox(height: 30),

              // App Info
              Center(
                child: Column(
                  children: [
                    Text(
                      'Zesty Foods Settings',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    Text(
                      'Version 1.0.0',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
