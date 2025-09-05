import 'package:flutter/material.dart';

class TermsConditionsPage extends StatelessWidget {
  const TermsConditionsPage({super.key});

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

  Widget _buildImportantNotice({
    required String title,
    required String content,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'Terms & Conditions',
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
                        Icons.description,
                        color: Colors.orange.shade600,
                        size: 32,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Terms & Conditions',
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
                    'Welcome to Zesty Foods! These Terms and Conditions govern your use of our food delivery service. By using our app and services, you agree to comply with these terms.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Effective Date: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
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

            _buildSection(
              title: '1. Acceptance of Terms',
              content:
                  'By accessing and using the Zesty Foods mobile application and services, you accept and agree to be bound by the terms and provision of this agreement. If you do not agree to abide by the above, please do not use this service.',
            ),

            _buildBulletSection(
              title: '2. Use of Service',
              points: [
                'You must be at least 18 years old to use our service',
                'You are responsible for maintaining the confidentiality of your account',
                'You agree to provide accurate and current information',
                'You will not use the service for any unlawful purpose',
                'One account per person is allowed',
                'You are responsible for all activities under your account',
              ],
            ),

            _buildBulletSection(
              title: '3. Orders and Payment',
              points: [
                'All orders are subject to availability and confirmation',
                'Prices are subject to change without notice',
                'Payment must be made at the time of ordering',
                'We reserve the right to refuse or cancel orders',
                'Delivery fees and taxes will be clearly displayed',
                'Promotional offers are subject to specific terms',
              ],
            ),

            _buildImportantNotice(
              title: 'Important: Order Modifications',
              content:
                  'Orders can only be modified or cancelled within 5 minutes of placement. After this time, orders enter preparation and cannot be changed.',
              icon: Icons.warning,
              color: Colors.amber.shade700,
            ),

            _buildBulletSection(
              title: '4. Delivery Terms',
              points: [
                'Delivery times are estimates and may vary',
                'You must be available to receive your order',
                'Delivery is limited to our service areas',
                'Additional charges may apply for remote locations',
                'We are not responsible for delays due to weather or traffic',
                'Someone must be present to receive the delivery',
              ],
            ),

            _buildBulletSection(
              title: '5. Refunds and Cancellations',
              points: [
                'Refunds are provided for cancelled orders within the allowed timeframe',
                'Quality issues will be addressed on a case-by-case basis',
                'Refunds will be processed to the original payment method',
                'Processing time for refunds is 3-7 business days',
                'Promotional discounts cannot be refunded as cash',
                'Repeated cancellations may result in account restrictions',
              ],
            ),

            _buildSection(
              title: '6. User Conduct',
              content:
                  'You agree not to use the service to:\n\n• Violate any laws or regulations\n• Impersonate another person or entity\n• Post false, misleading, or defamatory content\n• Interfere with the operation of the service\n• Attempt to gain unauthorized access to our systems\n• Use the service for commercial purposes without permission',
            ),

            _buildSection(
              title: '7. Intellectual Property',
              content:
                  'All content, features, and functionality of the Zesty Foods app are owned by us and are protected by copyright, trademark, and other intellectual property laws. You may not reproduce, distribute, or create derivative works without our written permission.',
            ),

            _buildImportantNotice(
              title: 'Liability Limitation',
              content:
                  'Zesty Foods shall not be liable for any indirect, incidental, special, or consequential damages resulting from the use or inability to use our service.',
              icon: Icons.shield,
              color: Colors.blue.shade600,
            ),

            _buildBulletSection(
              title: '8. Restaurant Partners',
              points: [
                'We act as a platform connecting you with restaurant partners',
                'Food quality and preparation are the responsibility of restaurants',
                'Restaurant information and menus are provided by the partners',
                'We reserve the right to remove restaurants from our platform',
                'Special dietary requirements should be communicated directly',
                'Restaurant availability may change without notice',
              ],
            ),

            _buildSection(
              title: '9. Privacy and Data',
              content:
                  'Your privacy is important to us. Our Privacy Policy, which is incorporated into these terms, explains how we collect, use, and protect your information. By using our service, you consent to our data practices as described in our Privacy Policy.',
            ),

            _buildBulletSection(
              title: '10. Account Termination',
              points: [
                'You may close your account at any time',
                'We may suspend or terminate accounts for violation of terms',
                'Outstanding balances must be settled before account closure',
                'Termination does not affect existing orders',
                'We reserve the right to refuse service to anyone',
                'Account data may be retained as required by law',
              ],
            ),

            _buildSection(
              title: '11. Dispute Resolution',
              content:
                  'Any disputes arising from the use of our service will be resolved through binding arbitration in accordance with the rules of the American Arbitration Association. You waive any right to participate in class-action lawsuits or class-wide arbitration.',
            ),

            _buildSection(
              title: '12. Force Majeure',
              content:
                  'We shall not be liable for any failure or delay in performance due to circumstances beyond our reasonable control, including but not limited to acts of God, natural disasters, war, terrorism, strikes, or government regulations.',
            ),

            _buildSection(
              title: '13. Governing Law',
              content:
                  'These Terms and Conditions are governed by and construed in accordance with the laws of [Your State/Country], without regard to its conflict of law provisions. Any legal action must be brought in the courts of [Your Jurisdiction].',
            ),

            _buildSection(
              title: '14. Changes to Terms',
              content:
                  'We reserve the right to modify these Terms and Conditions at any time. Changes will be effective immediately upon posting in the app. Your continued use of the service constitutes acceptance of any modifications.',
            ),

            _buildSection(
              title: '15. Contact Information',
              content:
                  'If you have any questions about these Terms and Conditions, please contact us:\n\nEmail: legal@zestyfoods.com\nPhone: +1 (555) 123-4567\nAddress: 123 Food Street, Culinary City, FC 12345\n\nCustomer Service: support@zestyfoods.com',
            ),

            _buildSection(
              title: '16. Severability',
              content:
                  'If any provision of these Terms and Conditions is found to be unenforceable or invalid, that provision will be limited or eliminated to the minimum extent necessary so that the remaining terms remain in full force and effect.',
            ),

            _buildSection(
              title: '17. Entire Agreement',
              content:
                  'These Terms and Conditions, along with our Privacy Policy, constitute the entire agreement between you and Zesty Foods regarding the use of our service and supersede all prior agreements and understandings.',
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
                  Icon(Icons.handshake, size: 40, color: Colors.green.shade600),
                  const SizedBox(height: 12),
                  const Text(
                    'Thank You for Choosing Zesty Foods',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'By using our service, you agree to these terms and help us provide the best food delivery experience.',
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
