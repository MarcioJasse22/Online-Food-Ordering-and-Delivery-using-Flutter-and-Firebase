class ValidationUtils {
  // Email validation
  static bool isValidEmail(String email) {
    if (email.isEmpty) return false;
    
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
    );
    return emailRegex.hasMatch(email);
  }

  // Password validation
  static bool isValidPassword(String password) {
    if (password.length < 8) return false;
    
    // At least one uppercase letter
    if (!password.contains(RegExp(r'[A-Z]'))) return false;
    
    // At least one lowercase letter
    if (!password.contains(RegExp(r'[a-z]'))) return false;
    
    // At least one digit
    if (!password.contains(RegExp(r'[0-9]'))) return false;
    
    // At least one special character
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) return false;
    
    return true;
  }

  // Phone number validation (Indian format)
  static bool isValidPhoneNumber(String phone) {
    if (phone.isEmpty) return false;
    
    // Remove any spaces, dashes, or parentheses
    final cleanPhone = phone.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    
    // Check if it's a valid Indian phone number
    // Should start with +91 or 91 or 0 and have 10 digits
    if (cleanPhone.startsWith('+91') && cleanPhone.length == 13) {
      return true;
    } else if (cleanPhone.startsWith('91') && cleanPhone.length == 12) {
      return true;
    } else if (cleanPhone.startsWith('0') && cleanPhone.length == 11) {
      return true;
    } else if (cleanPhone.length == 10 && !cleanPhone.startsWith('0')) {
      return true;
    }
    
    return false;
  }

  // Name validation
  static bool isValidName(String name) {
    if (name.isEmpty) return false;
    
    // Name should only contain letters, spaces, and common punctuation
    final nameRegex = RegExp(r'^[a-zA-Z\s\-\.]+$');
    return nameRegex.hasMatch(name) && name.trim().length >= 2;
  }

  // Address validation
  static bool isValidAddress(String address) {
    if (address.isEmpty) return false;
    
    // Address should be at least 10 characters
    return address.trim().length >= 10;
  }

  // PIN code validation (Indian format)
  static bool isValidPinCode(String pinCode) {
    if (pinCode.isEmpty) return false;
    
    // Indian PIN code should be 6 digits
    final pinCodeRegex = RegExp(r'^[1-9][0-9]{5}$');
    return pinCodeRegex.hasMatch(pinCode);
  }

  // Amount validation
  static bool isValidAmount(String amount) {
    if (amount.isEmpty) return false;
    
    try {
      final value = double.parse(amount);
      return value > 0 && value <= 100000; // Max amount 1 lakh
    } catch (e) {
      return false;
    }
  }

  // Quantity validation
  static bool isValidQuantity(String quantity) {
    if (quantity.isEmpty) return false;
    
    try {
      final value = int.parse(quantity);
      return value > 0 && value <= 100; // Max quantity 100
    } catch (e) {
      return false;
    }
  }

  // Card number validation (Luhn algorithm)
  static bool isValidCardNumber(String cardNumber) {
    if (cardNumber.isEmpty) return false;
    
    // Remove spaces and dashes
    final cleanCard = cardNumber.replaceAll(RegExp(r'[\s\-]'), '');
    
    // Check if it's numeric and has valid length
    if (!RegExp(r'^\d+$').hasMatch(cleanCard)) return false;
    if (cleanCard.length < 13 || cleanCard.length > 19) return false;
    
    // Luhn algorithm
    int sum = 0;
    bool alternate = false;
    
    for (int i = cleanCard.length - 1; i >= 0; i--) {
      int n = int.parse(cleanCard[i]);
      if (alternate) {
        n *= 2;
        if (n > 9) {
          n = (n % 10) + 1;
        }
      }
      sum += n;
      alternate = !alternate;
    }
    
    return (sum % 10) == 0;
  }

  // CVV validation
  static bool isValidCVV(String cvv) {
    if (cvv.isEmpty) return false;
    
    // CVV should be 3 or 4 digits
    final cvvRegex = RegExp(r'^\d{3,4}$');
    return cvvRegex.hasMatch(cvv);
  }

  // Expiry date validation
  static bool isValidExpiryDate(String expiryDate) {
    if (expiryDate.isEmpty) return false;
    
    // Format: MM/YY
    final expiryRegex = RegExp(r'^(0[1-9]|1[0-2])/([0-9]{2})$');
    if (!expiryRegex.hasMatch(expiryDate)) return false;
    
    final parts = expiryDate.split('/');
    final month = int.parse(parts[0]);
    final year = int.parse('20${parts[1]}');
    
    final now = DateTime.now();
    final currentYear = now.year;
    final currentMonth = now.month;
    
    if (year < currentYear) return false;
    if (year == currentYear && month < currentMonth) return false;
    
    return true;
  }

  // Get validation error message
  static String getEmailError(String email) {
    if (email.isEmpty) return 'Email is required';
    if (!isValidEmail(email)) return 'Please enter a valid email address';
    return '';
  }

  static String getPasswordError(String password) {
    if (password.isEmpty) return 'Password is required';
    if (password.length < 8) return 'Password must be at least 8 characters';
    if (!password.contains(RegExp(r'[A-Z]'))) return 'Password must contain at least one uppercase letter';
    if (!password.contains(RegExp(r'[a-z]'))) return 'Password must contain at least one lowercase letter';
    if (!password.contains(RegExp(r'[0-9]'))) return 'Password must contain at least one number';
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) return 'Password must contain at least one special character';
    return '';
  }

  static String getPhoneError(String phone) {
    if (phone.isEmpty) return 'Phone number is required';
    if (!isValidPhoneNumber(phone)) return 'Please enter a valid phone number';
    return '';
  }

  static String getNameError(String name) {
    if (name.isEmpty) return 'Name is required';
    if (!isValidName(name)) return 'Please enter a valid name';
    return '';
  }

  static String getAddressError(String address) {
    if (address.isEmpty) return 'Address is required';
    if (!isValidAddress(address)) return 'Address must be at least 10 characters';
    return '';
  }

  static String getPinCodeError(String pinCode) {
    if (pinCode.isEmpty) return 'PIN code is required';
    if (!isValidPinCode(pinCode)) return 'Please enter a valid 6-digit PIN code';
    return '';
  }

  static String getAmountError(String amount) {
    if (amount.isEmpty) return 'Amount is required';
    if (!isValidAmount(amount)) return 'Please enter a valid amount';
    return '';
  }

  static String getQuantityError(String quantity) {
    if (quantity.isEmpty) return 'Quantity is required';
    if (!isValidQuantity(quantity)) return 'Please enter a valid quantity (1-100)';
    return '';
  }
}
