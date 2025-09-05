class Donation {
  final String foodType;
  final String quantity;
  final String pickupAddress;
  final String pickupTime;
  final String ngoName;
  final String ngoContact;
  final DateTime date;
  final String? imagePath; // Add this field

  Donation({
    required this.foodType,
    required this.quantity,
    required this.pickupAddress,
    required this.pickupTime,
    required this.ngoName,
    required this.ngoContact,
    DateTime? date,
    this.imagePath, // Add this parameter
  }) : date = date ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'foodType': foodType,
      'quantity': quantity,
      'pickupAddress': pickupAddress,
      'pickupTime': pickupTime,
      'ngoName': ngoName,
      'ngoContact': ngoContact,
      'date': date.toIso8601String(),
      'imagePath': imagePath, // Add this
    };
  }

  factory Donation.fromJson(Map<String, dynamic> json) {
    return Donation(
      foodType: json['foodType'],
      quantity: json['quantity'],
      pickupAddress: json['pickupAddress'],
      pickupTime: json['pickupTime'],
      ngoName: json['ngoName'],
      ngoContact: json['ngoContact'],
      date: DateTime.parse(json['date']),
      imagePath: json['imagePath'], // Add this
    );
  }
}