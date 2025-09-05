// donation_database.dart
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zestyfoodapp/model/donation_model.dart';
import 'dart:convert';

class DonationDatabase {
  static Future<void> insertDonation(Donation donation) async {
    final prefs = await SharedPreferences.getInstance();
    final donationsJson = prefs.getStringList('donations') ?? [];
    donationsJson.add(json.encode(donation.toJson()));
    await prefs.setStringList('donations', donationsJson);
  }

  static Future<List<Donation>> getAllDonations() async {
    final prefs = await SharedPreferences.getInstance();
    final donationsJson = prefs.getStringList('donations') ?? [];
    return donationsJson.map((jsonStr) {
      return Donation.fromJson(json.decode(jsonStr));
    }).toList();
  }

  static Future<int> getDonationCount() async {
    final prefs = await SharedPreferences.getInstance();
    final donationsJson = prefs.getStringList('donations') ?? [];
    return donationsJson.length;
  }

  static Future<void> clearDonations() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('donations');
  }
}
