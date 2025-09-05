import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'donation_database.dart';
import 'package:zestyfoodapp/model/donation_model.dart';

class QuickDonatePage extends StatefulWidget {
  const QuickDonatePage({super.key});

  @override
  _QuickDonatePageState createState() => _QuickDonatePageState();
}

class _QuickDonatePageState extends State<QuickDonatePage> {
  List<Map<String, String>> favorites = [];
  bool _isLoading = true;
  bool _isSubmitting = false;
  SharedPreferences? prefs;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    try {
      prefs = await SharedPreferences.getInstance();
      final savedFavorites = prefs!.getStringList('donation_favorites') ?? [];
      favorites = savedFavorites.map((f) {
        final parts = f.split('|');
        return {
          'foodType': parts[0],
          'quantity': parts[1],
          'pickupAddress': parts[2],
          'pickupTime': parts[3],
          'ngoName': parts[4],
        };
      }).toList();
      setState(() => _isLoading = false);
    } catch (e) {
      print("Error loading favorites: $e");
      setState(() => _isLoading = false);
    }
  }

  Future<void> _quickDonate(Map<String, String> favorite) async {
    setState(() => _isSubmitting = true);
    print("Quick donating: ${favorite['foodType']}, ${favorite['quantity']}");

    try {
      final ngo = {'name': favorite['ngoName']!, 'contact': ''}; // Fetch contact if needed
      final donation = Donation(
        foodType: favorite['foodType']!,
        quantity: favorite['quantity']!,
        pickupAddress: favorite['pickupAddress']!,
        pickupTime: favorite['pickupTime']!,
        ngoName: favorite['ngoName']!,
        ngoContact: ngo['contact']!,
      );

      await DonationDatabase.insertDonation(donation);
      print("Quick donation saved to database");

      if (prefs != null) {
        int points = prefs!.getInt('donation_points') ?? 0;
        await prefs!.setInt('donation_points', points + 15); // 10 + 5 bonus for quick donate
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Quick donation recorded! Contact ${favorite['ngoName']} to coordinate.",
          ),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 5),
        ),
      );

      setState(() => _isSubmitting = false);
    } catch (e) {
      print("Error saving quick donation: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error saving donation: $e"),
          backgroundColor: Colors.red,
        ),
      );
      setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator(color: Colors.green)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Quick Donate Favorites",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.green,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Container(
        color: Colors.white,
        child: favorites.isEmpty
            ? Center(
                child: Text(
                  "No favorites saved yet. Add one on the donation form!",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              )
            : ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: favorites.length,
                itemBuilder: (context, index) {
                  final favorite = favorites[index];
                  return Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      title: Text(
                        "${favorite['foodType']} (${favorite['quantity']})",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text("To: ${favorite['ngoName']}\nAt: ${favorite['pickupTime']}"),
                      trailing: IconButton(
                        icon: Icon(Icons.favorite, color: Colors.green),
                        onPressed: _isSubmitting ? null : () => _quickDonate(favorite),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
