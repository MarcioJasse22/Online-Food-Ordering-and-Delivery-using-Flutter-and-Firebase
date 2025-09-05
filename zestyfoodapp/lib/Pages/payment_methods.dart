import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class PaymentMethodsPage extends StatefulWidget {
  final double subtotalAmount;
  final Map<String, dynamic> orderDetails;
  final VoidCallback onPaymentSuccess;

  const PaymentMethodsPage({
    super.key,
    required this.subtotalAmount,
    required this.orderDetails,
    required this.onPaymentSuccess,
  });

  @override
  _PaymentMethodsPageState createState() => _PaymentMethodsPageState();
}

class _PaymentMethodsPageState extends State<PaymentMethodsPage> {
  String selectedPaymentMethod = '';
  bool isLoading = false;

  // Helper method to calculate delivery fee
  double get deliveryFee => widget.subtotalAmount > 500 ? 0.0 : 40.0;

  // Helper method to calculate tax
  double get tax => widget.subtotalAmount * 0.05;

  // Helper method to calculate final total
  double get finalTotal => widget.subtotalAmount + deliveryFee + tax;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text(
          'Payment Methods',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: isLoading ? null : () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Select Payment Method',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 24),
                      PaymentOption(
                        icon: Icons.credit_card,
                        title: 'Credit/Debit Card',
                        subtitle: 'Visa, MasterCard, RuPay',
                        isSelected: selectedPaymentMethod == 'card',
                        onTap: () {
                          setState(() {
                            selectedPaymentMethod = 'card';
                          });
                        },
                      ),
                      PaymentOption(
                        icon: Icons.account_balance_wallet,
                        title: 'UPI Payment',
                        subtitle: 'Google Pay, PhonePe, Paytm',
                        isSelected: selectedPaymentMethod == 'upi',
                        onTap: () {
                          setState(() {
                            selectedPaymentMethod = 'upi';
                          });
                        },
                      ),
                      PaymentOption(
                        icon: Icons.account_balance,
                        title: 'Net Banking',
                        subtitle: 'All major banks supported',
                        isSelected: selectedPaymentMethod == 'netbanking',
                        onTap: () {
                          setState(() {
                            selectedPaymentMethod = 'netbanking';
                          });
                        },
                      ),
                      PaymentOption(
                        icon: Icons.money,
                        title: 'Cash on Delivery',
                        subtitle: 'Pay when order arrives',
                        isSelected: selectedPaymentMethod == 'cod',
                        onTap: () {
                          setState(() {
                            selectedPaymentMethod = 'cod';
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, -3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Order Summary',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    OrderSummaryRow('Subtotal:', '₹${widget.subtotalAmount.toStringAsFixed(0)}'),
                    OrderSummaryRow('Delivery Fee:', '₹${deliveryFee.toStringAsFixed(0)}'),
                    OrderSummaryRow('Tax (5%):', '₹${tax.toStringAsFixed(0)}'),
                    const Divider(height: 20),
                    OrderSummaryRow('Total Amount:', '₹${finalTotal.toStringAsFixed(0)}', isBold: true),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: selectedPaymentMethod.isNotEmpty && !isLoading
                            ? () => _handlePayment()
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 4,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        ),
                        child: isLoading
                            ? const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    'Processing...',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
                                    ),
                                    overflow: TextOverflow.visible,
                                  ),
                                ],
                              )
                            : Text(
                                selectedPaymentMethod.isNotEmpty
                                    ? 'Pay ₹${finalTotal.toStringAsFixed(0)}'
                                    : 'Select Payment Method',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  letterSpacing: 0.5,
                                ),
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.visible,
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (isLoading)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.orange),
              ),
            ),
        ],
      ),
    );
  }

  void _handlePayment() async {
    setState(() {
      isLoading = true;
    });
    try {
      switch (selectedPaymentMethod) {
        case 'card':
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CardPaymentPage(
                totalAmount: finalTotal,
                orderDetails: widget.orderDetails,
                onPaymentSuccess: widget.onPaymentSuccess,
              ),
            ),
          );
          break;
        case 'upi':
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => UPIPaymentPage(
                totalAmount: finalTotal,
                orderDetails: widget.orderDetails,
                onPaymentSuccess: widget.onPaymentSuccess,
              ),
            ),
          );
          break;
        case 'netbanking':
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NetBankingPage(
                totalAmount: finalTotal,
                orderDetails: widget.orderDetails,
                onPaymentSuccess: widget.onPaymentSuccess,
              ),
            ),
          );
          break;
        case 'cod':
          await _processCashOnDelivery();
          break;
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _processCashOnDelivery() async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 24),
              const SizedBox(width: 8),
              const Text('Order Confirmed!'),
            ],
          ),
          content: const Text('Your order will be delivered soon. Pay cash to the delivery person.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                widget.onPaymentSuccess();
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}

class CardPaymentPage extends StatefulWidget {
  final double totalAmount;
  final Map<String, dynamic> orderDetails;
  final VoidCallback onPaymentSuccess;

  const CardPaymentPage({
    super.key,
    required this.totalAmount,
    required this.orderDetails,
    required this.onPaymentSuccess,
  });

  @override
  _CardPaymentPageState createState() => _CardPaymentPageState();
}

class _CardPaymentPageState extends State<CardPaymentPage> {
  final _formKey = GlobalKey<FormState>();
  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();
  final _nameController = TextEditingController();
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text(
          'Card Payment',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: _isProcessing ? null : () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Enter Card Details',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _cardNumberController,
                    decoration: InputDecoration(
                      labelText: 'Card Number',
                      hintText: '1234 5678 9012 3456',
                      prefixIcon: const Icon(Icons.credit_card, color: Colors.orange),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.orange),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                    maxLength: 19,
                    onChanged: (value) {
                      final text = value.replaceAll(' ', '');
                      if (text.length <= 16) {
                        final formatted = text.replaceAllMapped(
                          RegExp(r'(\d{4})(?=\d)'),
                          (match) => '${match.group(1)} ',
                        );
                        _cardNumberController.value = _cardNumberController.value.copyWith(
                          text: formatted,
                          selection: TextSelection.collapsed(offset: formatted.length),
                        );
                      }
                    },
                    validator: (value) {
                      final cleanValue = value?.replaceAll(' ', '') ?? '';
                      if (cleanValue.length != 16 || !RegExp(r'^\d+$').hasMatch(cleanValue)) {
                        return 'Enter valid 16-digit card number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Cardholder Name',
                      hintText: 'John Doe',
                      prefixIcon: const Icon(Icons.person, color: Colors.orange),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.orange),
                      ),
                    ),
                    textCapitalization: TextCapitalization.words,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Enter cardholder name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _expiryController,
                          decoration: InputDecoration(
                            labelText: 'Expiry Date',
                            hintText: 'MM/YY',
                            prefixIcon: const Icon(Icons.date_range, color: Colors.orange),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Colors.orange),
                            ),
                          ),
                          keyboardType: TextInputType.number,
                          maxLength: 5,
                          onChanged: (value) {
                            if (value.length == 2 && !value.contains('/')) {
                              _expiryController.text = '$value/';
                              _expiryController.selection = TextSelection.fromPosition(
                                TextPosition(offset: _expiryController.text.length),
                              );
                            }
                          },
                          validator: (value) {
                            if (value == null || !RegExp(r'^\d{2}/\d{2}$').hasMatch(value)) {
                              return 'Enter MM/YY';
                            }
                            final parts = value.split('/');
                            final month = int.parse(parts[0]);
                            if (month < 1 || month > 12) {
                              return 'Invalid month';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _cvvController,
                          decoration: InputDecoration(
                            labelText: 'CVV',
                            hintText: '123',
                            prefixIcon: const Icon(Icons.security, color: Colors.orange),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Colors.orange),
                            ),
                          ),
                          keyboardType: TextInputType.number,
                          obscureText: true,
                          maxLength: 3,
                          validator: (value) {
                            if (value == null || value.length != 3 || !RegExp(r'^\d+$').hasMatch(value)) {
                              return 'Enter 3-digit CVV';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.security, color: Colors.blue.shade600),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Your payment information is encrypted and secure',
                            style: TextStyle(
                              color: Colors.blue.shade600,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Total Amount: ₹${widget.totalAmount.toStringAsFixed(0)}',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _isProcessing ? null : _processCardPayment,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 4,
                            ),
                            child: _isProcessing
                                ? const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        'Processing...',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  )
                                : Text(
                                    'Pay ₹${widget.totalAmount.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_isProcessing)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.orange),
              ),
            ),
        ],
      ),
    );
  }

  void _processCardPayment() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isProcessing = true;
      });

      // TODO: Integrate real payment gateway (e.g., Razorpay)
      // Example:
      // var options = {
      //   'key': 'YOUR_RAZORPAY_KEY',
      //   'amount': (widget.totalAmount * 100).toInt(), // in paise
      //   'name': 'Food Delivery App',
      //   'description': 'Order Payment',
      //   'prefill': {'contact': 'user_phone', 'email': 'user_email'},
      // };
      // Call Razorpay API and handle response

      await Future.delayed(const Duration(seconds: 3));
      setState(() {
        _isProcessing = false;
      });

      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            title: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: 24),
                const SizedBox(width: 8),
                const Text('Payment Successful!'),
              ],
            ),
            content: const Text('Your order has been confirmed and will be prepared soon.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  widget.onPaymentSuccess();
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Continue'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  void dispose() {
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _nameController.dispose();
    super.dispose();
  }
}

class UPIPaymentPage extends StatefulWidget {
  final double totalAmount;
  final Map<String, dynamic> orderDetails;
  final VoidCallback onPaymentSuccess;

  const UPIPaymentPage({
    super.key,
    required this.totalAmount,
    required this.orderDetails,
    required this.onPaymentSuccess,
  });

  @override
  _UPIPaymentPageState createState() => _UPIPaymentPageState();
}

class _UPIPaymentPageState extends State<UPIPaymentPage> {
  String selectedUPI = '';
  bool isLoading = false;

  final List<Map<String, dynamic>> upiApps = [
    {
      'name': 'Google Pay',
      'icon': Icons.account_balance_wallet,
      'color': Colors.blue,
      'upiId': 'merchant@gpay',
      'scheme': 'gpay',
    },
    {
      'name': 'PhonePe',
      'icon': Icons.phone_android,
      'color': Colors.purple,
      'upiId': 'merchant@phonepe',
      'scheme': 'phonepe',
    },
    {
      'name': 'Paytm',
      'icon': Icons.payment,
      'color': Colors.indigo,
      'upiId': 'merchant@paytm',
      'scheme': 'paytm',
    },
    {
      'name': 'Amazon Pay',
      'icon': Icons.shopping_bag,
      'color': Colors.orange,
      'upiId': 'merchant@amazonpay',
      'scheme': 'amazonpay',
    },
    {
      'name': 'BHIM UPI',
      'icon': Icons.account_balance,
      'color': Colors.green,
      'upiId': 'merchant@upi',
      'scheme': 'bhim',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text(
          'UPI Payment',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: isLoading ? null : () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Choose UPI App',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Select your preferred UPI payment app',
                        style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                      ),
                      const SizedBox(height: 24),
                      ...upiApps.map((upi) => Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: PaymentOption(
                              icon: upi['icon'],
                              title: upi['name'],
                              subtitle: 'Fast & secure payments',
                              iconColor: upi['color'],
                              isSelected: selectedUPI == upi['name'],
                              onTap: () {
                                setState(() {
                                  selectedUPI = upi['name'];
                                });
                              },
                            ),
                          )),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, -3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'Total Amount: ₹${widget.totalAmount.toStringAsFixed(0)}',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: selectedUPI.isNotEmpty && !isLoading ? _processUPIPayment : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 4,
                        ),
                        child: isLoading
                            ? const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    'Processing...',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                selectedUPI.isNotEmpty ? 'Continue with $selectedUPI' : 'Select UPI App',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (isLoading)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.orange),
              ),
            ),
        ],
      ),
    );
  }

  void _processUPIPayment() async {
    setState(() {
      isLoading = true;
    });
    try {
      final selectedApp = upiApps.firstWhere(
        (app) => app['name'] == selectedUPI,
        orElse: () => throw Exception('Selected UPI app not found'),
      );
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => UPIQRScanPage(
            totalAmount: widget.totalAmount,
            selectedUPI: selectedUPI,
            selectedApp: selectedApp,
            orderDetails: widget.orderDetails,
            onPaymentSuccess: widget.onPaymentSuccess,
          ),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
}

class NetBankingPage extends StatefulWidget {
  final double totalAmount;
  final Map<String, dynamic> orderDetails;
  final VoidCallback onPaymentSuccess;

  const NetBankingPage({
    super.key,
    required this.totalAmount,
    required this.orderDetails,
    required this.onPaymentSuccess,
  });

  @override
  _NetBankingPageState createState() => _NetBankingPageState();
}

class _NetBankingPageState extends State<NetBankingPage> {
  String selectedBank = '';
  bool isLoading = false;

  final List<Map<String, String>> banks = [
    {'name': 'State Bank of India', 'short': 'SBI'},
    {'name': 'HDFC Bank', 'short': 'HDFC'},
    {'name': 'ICICI Bank', 'short': 'ICICI'},
    {'name': 'Axis Bank', 'short': 'AXIS'},
    {'name': 'Punjab National Bank', 'short': 'PNB'},
    {'name': 'Bank of Baroda', 'short': 'BOB'},
    {'name': 'Canara Bank', 'short': 'CB'},
    {'name': 'Union Bank of India', 'short': 'UBI'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text(
          'Net Banking',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: isLoading ? null : () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Select Your Bank',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Choose your bank for secure online banking',
                        style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                      ),
                      const SizedBox(height: 24),
                      ...banks.map((bank) => Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: PaymentOption(
                              icon: Icons.account_balance,
                              title: bank['name']!,
                              subtitle: 'Secure online banking',
                              isSelected: selectedBank == bank['name'],
                              onTap: () {
                                setState(() {
                                  selectedBank = bank['name']!;
                                });
                              },
                            ),
                          )),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, -3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'Total Amount: ₹${widget.totalAmount.toStringAsFixed(0)}',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: selectedBank.isNotEmpty && !isLoading ? _processNetBanking : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 4,
                        ),
                        child: isLoading
                            ? const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    'Processing...',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                selectedBank.isNotEmpty ? 'Continue to $selectedBank' : 'Select Bank',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (isLoading)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.orange),
              ),
            ),
        ],
      ),
    );
  }

  void _processNetBanking() async {
    setState(() {
      isLoading = true;
    });
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Row(
            children: [
              Icon(Icons.security, color: Colors.blue, size: 24),
              const SizedBox(width: 8),
              const Text('Redirecting to Bank'),
            ],
          ),
          content: Text('You will be redirected to $selectedBank for secure payment.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _simulateNetBankingPayment();
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Continue'),
            ),
          ],
        );
      },
    );
    setState(() {
      isLoading = false;
    });
  }

  void _simulateNetBankingPayment() async {
    setState(() {
      isLoading = true;
    });

    // TODO: Integrate real payment gateway (e.g., Razorpay)
    // Example:
    // var options = {
    //   'key': 'YOUR_RAZORPAY_KEY',
    //   'amount': (widget.totalAmount * 100).toInt(), // in paise
    //   'name': 'Food Delivery App',
    //   'description': 'Order Payment',
    //   'prefill': {'contact': 'user_phone', 'email': 'user_email'},
    // };
    // Call Razorpay API and handle response

    await Future.delayed(const Duration(seconds: 3));
    setState(() {
      isLoading = false;
    });

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 24),
              const SizedBox(width: 8),
              const Text('Payment Successful!'),
            ],
          ),
          content: Text('Your payment through $selectedBank was successful.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                widget.onPaymentSuccess();
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Continue'),
            ),
          ],
        );
      },
    );
  }
}

class UPIQRScanPage extends StatefulWidget {
  final double totalAmount;
  final String selectedUPI;
  final Map<String, dynamic> selectedApp;
  final Map<String, dynamic> orderDetails;
  final VoidCallback onPaymentSuccess;

  const UPIQRScanPage({
    super.key,
    required this.totalAmount,
    required this.selectedUPI,
    required this.selectedApp,
    required this.orderDetails,
    required this.onPaymentSuccess,
  });

  @override
  _UPIQRScanPageState createState() => _UPIQRScanPageState();
}

class _UPIQRScanPageState extends State<UPIQRScanPage> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isProcessing = false;
  String _qrData = '';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(
      begin: 0.95,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _generateUPIQRData();
  }

  void _generateUPIQRData() {
    try {
      final upiId = widget.selectedApp['upiId'] as String;
      final amount = widget.totalAmount.toStringAsFixed(2);
      final merchantName = 'Food Delivery App';
      final note = 'Payment for Order #${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

      _qrData = 'upi://pay?pa=$upiId&pn=$merchantName&am=$amount&cu=INR&tn=$note';
      setState(() {});
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error generating QR code: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text(
          'Scan QR Code',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: _isProcessing ? null : () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Scan QR Code to Pay with ${widget.selectedUPI}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Open ${widget.selectedUPI} app and scan the QR code below',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 40),
            AnimatedBuilder(
              animation: _scaleAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnimation.value,
                  child: Container(
                    width: 280,
                    height: 280,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 2,
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: _qrData.isNotEmpty
                        ? QrImageView(
                            data: _qrData,
                            version: QrVersions.auto,
                            size: 240,
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            errorCorrectionLevel: QrErrorCorrectLevel.M,
                            gapless: true,
                          )
                        : Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300, width: 2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Center(
                              child: CircularProgressIndicator(color: Colors.orange),
                            ),
                          ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (widget.selectedApp['color'] as Color).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: (widget.selectedApp['color'] as Color).withOpacity(0.3),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    widget.selectedApp['icon'] as IconData,
                    color: widget.selectedApp['color'] as Color,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Optimized for ${widget.selectedUPI}',
                    style: TextStyle(
                      color: widget.selectedApp['color'] as Color,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Payment App:', style: TextStyle(fontSize: 16)),
                      Text(
                        widget.selectedUPI,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Amount to Pay:', style: TextStyle(fontSize: 16)),
                      Text(
                        '₹${widget.totalAmount.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Merchant:', style: TextStyle(fontSize: 16)),
                      const Text(
                        'Food Delivery App',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue.shade600),
                      const SizedBox(width: 8),
                      Text(
                        'How to pay:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '1. Open your ${widget.selectedUPI} app\n'
                    '2. Tap on "Scan & Pay" or QR scanner\n'
                    '3. Point camera at the QR code above\n'
                    '4. Verify amount and complete payment\n'
                    '5. Click "I have completed the payment" below',
                    style: TextStyle(
                      color: Colors.blue.shade600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.check_circle_outline, color: Colors.green.shade600),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Payment will be automatically verified once completed',
                      style: TextStyle(
                        color: Colors.green.shade600,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isProcessing ? null : () => _simulatePaymentSuccess(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
                child: _isProcessing
                    ? const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Verifying Payment...',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      )
                    : const Text(
                        'I have completed the payment',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Click above only after completing payment in your UPI app',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _simulatePaymentSuccess() async {
    setState(() {
      _isProcessing = true;
    });

    // TODO: Integrate real payment gateway (e.g., Razorpay)
    // Example:
    // var options = {
    //   'key': 'YOUR_RAZORPAY_KEY',
    //   'amount': (widget.totalAmount * 100).toInt(), // in paise
    //   'name': 'Food Delivery App',
    //   'description': 'Order Payment',
    //   'prefill': {'contact': 'user_phone', 'email': 'user_email'},
    //   'upi': {'vpa': widget.selectedApp['upiId']},
    // };
    // Call Razorpay API and handle response

    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isProcessing = false;
    });

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 24),
              const SizedBox(width: 8),
              const Text('Payment Successful!'),
            ],
          ),
          content: Text(
            'Your payment of ₹${widget.totalAmount.toStringAsFixed(0)} via ${widget.selectedUPI} was successful. '
            'Your order has been confirmed and will be prepared shortly.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                widget.onPaymentSuccess();
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Continue'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}

class PaymentOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Color? iconColor;
  final bool isSelected;
  final VoidCallback onTap;

  const PaymentOption({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.iconColor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: isSelected ? Colors.orange : Colors.grey.shade300,
              width: isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 6,
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (iconColor ?? Colors.orange).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: iconColor ?? Colors.orange,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Radio<bool>(
                value: true,
                groupValue: isSelected,
                onChanged: (value) => onTap(),
                activeColor: Colors.orange,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrderSummaryRow extends StatelessWidget {
  final String label;
  final String amount;
  final bool isBold;

  const OrderSummaryRow(
    this.label,
    this.amount, {
    super.key,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isBold ? 18 : 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: isBold ? Colors.black : Colors.grey.shade700,
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: isBold ? 18 : 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
              color: isBold ? Colors.orange : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}