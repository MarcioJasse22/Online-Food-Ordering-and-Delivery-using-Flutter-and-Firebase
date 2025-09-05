import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  Widget _buildSection({required String title, required String content}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey.shade700,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 8, right: 12),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: Colors.orange.shade600,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade700,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletSection({
    required String title,
    required List<String> points,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          ...points.map((point) => _buildBulletPoint(point)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'Privacy Policy',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.orange,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.privacy_tip,
                        color: Colors.orange.shade600,
                        size: 32,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Privacy Policy',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'At Zesty Foods, we are committed to protecting your privacy and ensuring the security of your personal information. This Privacy Policy explains how we collect, use, and safeguard your data.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Last updated: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _buildBulletSection(
              title: '1. Information We Collect',
              points: [
                'Personal information (name, email address, phone number)',
                'Delivery addresses and location data',
                'Payment information (encrypted and securely stored)',
                'Order history and preferences',
                'Device information and app usage data',
                'Reviews and ratings you provide',
              ],
            ),

            _buildBulletSection(
              title: '2. How We Use Your Information',
              points: [
                'Process and fulfill your food orders',
                'Provide customer support and respond to inquiries',
                'Send order confirmations and delivery updates',
                'Improve our app and services',
                'Send promotional offers and notifications (with your consent)',
                'Prevent fraud and ensure platform security',
              ],
            ),

            _buildSection(
              title: '3. Information Sharing',
              content:
                  'We do not sell, trade, or rent your personal information to third parties. We only share your information with:\n\n• Restaurant partners to fulfill your orders\n• Delivery partners to complete deliveries\n• Payment processors to handle transactions securely\n• Service providers who help us operate our platform\n\nAll third parties are bound by strict confidentiality agreements.',
            ),

            _buildBulletSection(
              title: '4. Data Security',
              points: [
                'We use industry-standard encryption to protect your data',
                'Payment information is processed through secure, PCI-compliant systems',
                'Regular security audits and monitoring',
                'Limited access to personal information on a need-to-know basis',
                'Secure data storage with backup and recovery systems',
              ],
            ),

            _buildBulletSection(
              title: '5. Your Privacy Rights',
              points: [
                'Access your personal information we have stored',
                'Request correction of inaccurate information',
                'Request deletion of your account and data',
                'Opt-out of promotional communications',
                'Control location sharing and notification preferences',
                'Download a copy of your data',
              ],
            ),

            _buildSection(
              title: '6. Cookies and Tracking',
              content:
                  'We use cookies and similar technologies to enhance your experience, remember your preferences, and analyze app usage. You can control cookie settings through your device preferences, though some features may not work properly if cookies are disabled.',
            ),

            _buildSection(
              title: '7. Location Information',
              content:
                  'We collect location data to show nearby restaurants, calculate delivery fees, and provide accurate delivery services. Location sharing can be controlled through your device settings. We do not share precise location data with third parties except as necessary for order fulfillment.',
            ),

            _buildSection(
              title: '8. Children\'s Privacy',
              content:
                  'Our services are not intended for children under 13. We do not knowingly collect personal information from children. If we become aware that a child has provided us with personal information, we will take steps to delete such information.',
            ),

            _buildSection(
              title: '9. Data Retention',
              content:
                  'We retain your personal information for as long as necessary to provide our services and comply with legal obligations. Order history and transaction records are kept for accounting and customer service purposes. You can request deletion of your account at any time.',
            ),

            _buildSection(
              title: '10. International Data Transfers',
              content:
                  'Your information may be transferred to and processed in countries other than your own. We ensure that such transfers comply with applicable data protection laws and implement appropriate safeguards to protect your information.',
            ),

            _buildSection(
              title: '11. Policy Updates',
              content:
                  'We may update this Privacy Policy from time to time. We will notify you of any material changes through the app or email. Your continued use of our services after such modifications constitutes your acceptance of the updated policy.',
            ),

            _buildSection(
              title: '12. Contact Information',
              content:
                  'If you have any questions, concerns, or requests regarding this Privacy Policy or your personal information, please contact us:\n\nEmail: privacy@zestyfoods.com\nPhone: +1 (555) 123-4567\nAddress: 123 Food Street, Culinary City, FC 12345\n\nData Protection Officer: privacy-officer@zestyfoods.com',
            ),

            // Footer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.only(top: 20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Icon(Icons.security, size: 40, color: Colors.green.shade600),
                  const SizedBox(height: 12),
                  const Text(
                    'Your Privacy Matters',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We are committed to protecting your personal information and maintaining your trust.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
