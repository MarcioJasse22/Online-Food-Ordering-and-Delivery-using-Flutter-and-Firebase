import 'package:flutter/material.dart';
import 'package:zestyfoodapp/Pages/login.dart';
import 'user_session.dart';
import 'package:zestyfoodapp/Pages/payment_methods.dart';
import 'package:zestyfoodapp/Pages/help_and_support.dart';
import 'package:zestyfoodapp/Pages/privacy_policy.dart';
import 'package:zestyfoodapp/Pages/terms_and_conditions.dart';
import 'package:zestyfoodapp/Pages/notifications_page.dart';
import 'package:zestyfoodapp/Pages/language_page.dart';
import 'package:zestyfoodapp/Pages/about_us.dart';
import 'package:zestyfoodapp/Pages/settings.dart';
import 'package:zestyfoodapp/Pages/orders_page.dart';
//import 'package:zestyfoodapp/Pages/rate_us.dart';
import 'package:zestyfoodapp/Pages/zesty_wallet.dart';
import 'package:zestyfoodapp/Pages/refer_and_earn.dart';
import 'package:zestyfoodapp/Pages/rewards_and_credits_page.dart';
import 'package:zestyfoodapp/Pages/favourites_page.dart';
import 'package:zestyfoodapp/Pages/reorder_page.dart';
import 'donationFormPage.dart'; // Import the donation form page
import 'donation_database.dart'; // Import donation database
import 'map_page.dart'; // Import the map page

class ProfilePage extends StatefulWidget {
  final String? userName;
  final String? userEmail;

  const ProfilePage({super.key, this.userName, this.userEmail});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  bool _isEditing = false;
  int _donationCount = 0;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.userName ?? UserSession().userName ?? "Guest User",
    );
    _emailController = TextEditingController(
      text: widget.userEmail ?? UserSession().userEmail ?? "guest@example.com",
    );
    _loadDonationCount();
  }

  Future<void> _loadDonationCount() async {
    final count = await DonationDatabase.getDonationCount();
    setState(() {
      _donationCount = count;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
    });
  }

  void _saveProfile() {
    UserSession().updateUserInfo(
      name: _nameController.text,
      email: _emailController.text,
    );

    setState(() {
      _isEditing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile updated successfully!'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ),
            TextButton(
              onPressed: () {
                UserSession().logout();
                Navigator.of(context).pop();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LogIn()),
                  (Route<dynamic> route) => false,
                );
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  void _navigateToPaymentMethods() {
    // Show a dialog to explain that this is just for managing payment methods
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Row(
            children: [
              Icon(Icons.payment, color: Colors.orange, size: 24),
              const SizedBox(width: 8),
              const Text('Payment Methods'),
            ],
          ),
          content: const Text(
            'Here you can view and manage your saved payment methods. To make a payment, please add items to your cart first.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PaymentMethodsPage(
                      subtotalAmount: 0.0, // Fixed: Changed from totalAmount to subtotalAmount
                      onPaymentSuccess: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Payment method saved successfully!'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      orderDetails: const {
                        'items': [],
                        'address': 'Default Address',
                      },
                    ),
                  ),
                );
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('View Methods'),
            ),
          ],
        );
      },
    );
  }

  void _navigateToNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const NotificationsPage()),
    );
  }

  void _navigateToHelpSupport() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HelpSupportPage()),
    );
  }

  void _navigateToPrivacyPolicy() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PrivacyPolicyPage()),
    );
  }

  void _navigateToTermsConditions() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TermsConditionsPage()),
    );
  }

  void _navigateToLanguage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LanguagePage()),
    );
  }



  void _navigateToSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SettingsPage()),
    );
  }

  void _navigateToAboutUs() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AboutUsPage()),
    );
  }

  void _navigateToMyOrders() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const OrdersPage()),
    );
  }

  void _navigateToFavorites() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const FavoritesPage()),
    );
  }

  void _navigateToReorder() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ReorderPage()),
    );
  }

  void _navigateToWallet() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ZestyWalletPage()),
    );
  }

  void _navigateToRewards() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RewardsAndCreditsPage()),
    );
  }

  void _navigateToReferAndEarn() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ReferAndEarnPage()),
    );
  }

  void _navigateToDonation() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DonationFormPage()),
    ).then((_) {
      // Refresh donation count when returning from donation form
      _loadDonationCount();
    });
  }

  void _navigateToAddressManager() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DeliveryAddress()),
    );
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature coming soon!'),
        backgroundColor: Colors.orange,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  Widget _buildProfileTile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    Widget? trailing,
    Color? iconColor,
    Color? iconBgColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.08),
            spreadRadius: 1,
            blurRadius: 8,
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
            color: iconBgColor ?? Colors.orange.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: iconColor ?? Colors.orange.shade600,
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
        ),
        trailing: trailing ??
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey.shade400,
              size: 16,
            ),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildEditableField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _isEditing ? Colors.orange.shade300 : Colors.grey.shade200,
          width: _isEditing ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.05),
            spreadRadius: 1,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        enabled: _isEditing,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.black87,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: _isEditing ? Colors.orange.shade600 : Colors.grey.shade600,
          ),
          prefixIcon: Icon(
            icon,
            color: _isEditing ? Colors.orange.shade600 : Colors.grey.shade500,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 24, 4, 12),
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

  @override
  Widget build(BuildContext context) {
    final userSession = UserSession();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.orange,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (_isEditing)
            TextButton(
              onPressed: _saveProfile,
              child: const Text(
                'Save',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.3),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          spreadRadius: 1,
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.orange.shade50,
                      child: Icon(
                        Icons.person,
                        size: 60,
                        color: Colors.orange.shade600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    userSession.userName ?? "Guest User",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    userSession.userEmail ?? "guest@example.com",
                    style: TextStyle(
                      fontSize: 16,
                                              color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: _toggleEdit,
                    icon: Icon(_isEditing ? Icons.close : Icons.edit),
                    label: Text(_isEditing ? 'Cancel' : 'Edit Profile'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.orange.shade600,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      elevation: 2,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_isEditing) ...[
                    _buildSectionTitle('Edit Information'),
                    _buildEditableField(
                      controller: _nameController,
                      label: 'Full Name',
                      icon: Icons.person_outline,
                    ),
                    _buildEditableField(
                      controller: _emailController,
                      label: 'Email Address',
                      icon: Icons.email_outlined,
                    ),
                  ] else ...[
                    // Food & Orders Section
                    _buildSectionTitle('Food & Orders'),
                    _buildProfileTile(
                      icon: Icons.receipt_long_outlined,
                      title: 'My Orders',
                      subtitle: 'View your order history and track orders',
                      onTap: _navigateToMyOrders,
                      iconColor: Colors.green.shade600,
                      iconBgColor: Colors.green.shade50,
                    ),
                    _buildProfileTile(
                      icon: Icons.favorite_outline,
                      title: 'Favorites',
                      subtitle: 'Your favorite restaurants and dishes',
                      onTap: _navigateToFavorites,
                      iconColor: Colors.red.shade600,
                      iconBgColor: Colors.red.shade50,
                    ),
                    _buildProfileTile(
                      icon: Icons.replay_outlined,
                      title: 'Reorder',
                      subtitle: 'Quickly reorder your previous meals',
                      onTap: _navigateToReorder,
                      iconColor: Colors.blue.shade600,
                      iconBgColor: Colors.blue.shade50,
                    ),

                    // Payments & Rewards Section
                    _buildSectionTitle('Payments & Rewards'),
                    _buildProfileTile(
                      icon: Icons.payment_outlined,
                      title: 'Payment Methods',
                      subtitle: 'Manage cards and payment options',
                      onTap: _navigateToPaymentMethods,
                    ),
                    _buildProfileTile(
                      icon: Icons.account_balance_wallet_outlined,
                      title: 'Zesty Wallet',
                      subtitle: 'Add money and view transaction history',
                      onTap: _navigateToWallet,
                      iconColor: Colors.purple.shade600,
                      iconBgColor: Colors.purple.shade50,
                    ),
                    _buildProfileTile(
                      icon: Icons.card_giftcard_outlined,
                      title: 'Rewards & Credits',
                      subtitle: 'View your reward points and credits',
                      onTap: _navigateToRewards,
                      iconColor: Colors.amber.shade700,
                      iconBgColor: Colors.amber.shade50,
                    ),
                    _buildProfileTile(
                      icon: Icons.people_outline,
                      title: 'Refer & Earn',
                      subtitle: 'Invite friends and earn rewards',
                      onTap: _navigateToReferAndEarn,
                      iconColor: Colors.teal.shade600,
                      iconBgColor: Colors.teal.shade50,
                    ),

                    // Account Settings Section
                    _buildSectionTitle('Account Settings'),
                    _buildProfileTile(
                      icon: Icons.map_outlined,
                      title: 'Address Manager',
                      subtitle: 'Add and manage your delivery locations',
                      onTap: _navigateToAddressManager,
                      iconColor: Colors.deepPurple.shade600,
                      iconBgColor: Colors.deepPurple.shade50,
                    ),
                    _buildProfileTile(
                      icon: Icons.notifications_outlined,
                      title: 'Notifications',
                      subtitle: 'Manage your notification preferences',
                      onTap: _navigateToNotifications,
                      iconColor: Colors.indigo.shade600,
                      iconBgColor: Colors.indigo.shade50,
                    ),
                    _buildProfileTile(
                      icon: Icons.language_outlined,
                      title: 'Language',
                      subtitle: 'Choose your preferred language',
                      onTap: _navigateToLanguage,
                      iconColor: Colors.cyan.shade600,
                      iconBgColor: Colors.cyan.shade50,
                    ),

                    _buildProfileTile(
                      icon: Icons.settings_outlined,
                      title: 'Settings',
                      subtitle: 'App preferences and configurations',
                      onTap: _navigateToSettings,
                      iconColor: Colors.grey.shade700,
                      iconBgColor: Colors.grey.shade100,
                    ),

                    // Support & Legal Section
                    _buildSectionTitle('Support & Legal'),
                    _buildProfileTile(
                      icon: Icons.volunteer_activism,
                      title: 'Donate Food',
                      subtitle: _donationCount > 0 
                          ? 'Donate leftovers to NGOs • $_donationCount donations'
                          : 'Donate leftovers to NGOs and help the community',
                      onTap: _navigateToDonation,
                      iconColor: Colors.green.shade700,
                      iconBgColor: Colors.green.shade50,
                      trailing: _donationCount > 0
                          ? Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.green.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '$_donationCount',
                                style: TextStyle(
                                  color: Colors.green.shade700,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            )
                          : Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.grey.shade400,
                              size: 16,
                            ),
                    ),
                    _buildProfileTile(
                      icon: Icons.help_outline,
                      title: 'Help & Support',
                      subtitle: 'Get help or contact support',
                      onTap: _navigateToHelpSupport,
                    ),
                    _buildProfileTile(
                      icon: Icons.info_outline,
                      title: 'About Us',
                      subtitle: 'Learn more about Zesty Foods',
                      onTap: _navigateToAboutUs,
                      iconColor: Colors.cyan.shade600,
                      iconBgColor: Colors.cyan.shade50,
                    ),
                    _buildProfileTile(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Privacy Policy',
                      subtitle: 'Read our privacy policy',
                      onTap: _navigateToPrivacyPolicy,
                    ),
                    _buildProfileTile(
                      icon: Icons.description_outlined,
                      title: 'Terms & Conditions',
                      subtitle: 'Read our terms and conditions',
                      onTap: _navigateToTermsConditions,
                    ),
                    _buildProfileTile(
                      icon: Icons.star_rate_outlined,
                      title: 'Rate Us',
                      subtitle: 'Rate Zesty Foods on app store',
                      onTap: () => _showComingSoon('App store rating'),
                      iconColor: Colors.orange.shade600,
                      iconBgColor: Colors.orange.shade50,
                    ),

                    const SizedBox(height: 8),

                    // Logout Button
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.08),
                            spreadRadius: 1,
                            blurRadius: 8,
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
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.logout,
                            color: Colors.red.shade600,
                            size: 24,
                          ),
                        ),
                        title: const Text(
                          'Logout',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.red,
                          ),
                        ),
                        subtitle: Text(
                          'Sign out of your account',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.red.shade400,
                          size: 16,
                        ),
                        onTap: _logout,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // App Version Info
                    Center(
                      child: Column(
                        children: [
                          Text(
                            'Zesty Foods',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}