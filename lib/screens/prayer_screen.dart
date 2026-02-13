import 'package:flutter/material.dart';
import '../models/prayer_data.dart';

class PrayerScreen extends StatelessWidget {
  final String prayerId;

  const PrayerScreen({super.key, required this.prayerId});

  @override
  Widget build(BuildContext context) {
    final data = PrayerData.prayers[prayerId];

    if (data == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Prayer not found')),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(data['title']),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Image if available
            if (data['image'] != null)
              Image.asset(
                data['image'],
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Container(
                      height: 200, 
                      color: Colors.grey[200], 
                      child: const Center(
                        child: Icon(Icons.church, size: 60, color: Colors.grey),
                      ),
                    ),
              ),
            
            // Prayer Content Card
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      // Decorative icon
                      const Icon(
                        Icons.auto_awesome,
                        size: 32,
                        color: Color(0xFF8B0000),
                      ),
                      const SizedBox(height: 16),
                      
                      // Prayer Text
                      Text(
                        data['content'],
                        style: TextStyle(
                          fontSize: 18,
                          height: 1.7,
                          color: Colors.grey[800],
                          fontFamily: 'Serif',
                        ),
                        textAlign: TextAlign.center,
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Decorative divider
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey[400])),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Icon(Icons.church, size: 20, color: Color(0xFF8B0000)),
                          ),
                          Expanded(child: Divider(color: Colors.grey[400])),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
