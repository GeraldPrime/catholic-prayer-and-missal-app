import 'package:flutter/material.dart';
import '../models/prayer_data.dart';

class LitanyScreen extends StatelessWidget {
  final String prayerId;

  const LitanyScreen({super.key, required this.prayerId});

  @override
  Widget build(BuildContext context) {
    final data = PrayerData.prayers[prayerId];

    if (data == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Prayer not found')),
      );
    }

    // Split content into lines for parsing
    final List<String> lines = (data['content'] as String).split('\n');

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(data['title']),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Center(
              child: Text(
                data['title'],
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF8B0000),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Content
            ...lines.map((line) => _buildLitanyLine(line)).toList(),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildLitanyLine(String line) {
    if (line.trim().isEmpty) {
      return const SizedBox(height: 12);
    }

    String part1 = line;
    String part2 = '';

    // Logic to split the invocation from the response
    if (line.contains('(')) {
      final parts = line.split('(');
      part1 = parts[0].trim();
      part2 = parts[1].replaceAll(')', '').trim();
    } else if (line.toLowerCase().endsWith('pray for us.')) {
      part1 = line.substring(0, line.toLowerCase().lastIndexOf('pray for us.')).trim();
      if (part1.endsWith(',')) part1 = part1.substring(0, part1.length - 1);
      part2 = 'pray for us.';
    } else if (line.toLowerCase().endsWith('have mercy on us.')) {
      part1 = line.substring(0, line.toLowerCase().lastIndexOf('have mercy on us.')).trim();
      if (part1.endsWith(',')) part1 = part1.substring(0, part1.length - 1);
      part2 = 'have mercy on us.';
    } else if (line.toLowerCase().endsWith('hear us.')) {
       part1 = line.substring(0, line.toLowerCase().lastIndexOf('hear us.')).trim();
       if (part1.endsWith(',')) part1 = part1.substring(0, part1.length - 1);
       part2 = 'hear us.';
    } else if (line.toLowerCase().endsWith('spare us, o lord.')) {
       part1 = line.substring(0, line.toLowerCase().lastIndexOf('spare us, o lord.')).trim();
       if (part1.endsWith(',')) part1 = part1.substring(0, part1.length - 1);
       part2 = 'Spare us, O Lord.';
    } else if (line.toLowerCase().endsWith('graciously hear us, o lord.')) {
       part1 = line.substring(0, line.toLowerCase().lastIndexOf('graciously hear us, o lord.')).trim();
       if (part1.endsWith(',')) part1 = part1.substring(0, part1.length - 1);
       part2 = 'Graciously hear us, O Lord.';
    } else if (line.toLowerCase().endsWith('deliver us, o lord.')) {
       part1 = line.substring(0, line.toLowerCase().lastIndexOf('deliver us, o lord.')).trim();
       if (part1.endsWith(',')) part1 = part1.substring(0, part1.length - 1);
       part2 = 'Deliver us, O Lord.';
    } else if (line.toLowerCase().endsWith('we beseech you, hear us.')) {
       part1 = line.substring(0, line.toLowerCase().lastIndexOf('we beseech you, hear us.')).trim();
       if (part1.endsWith(',')) part1 = part1.substring(0, part1.length - 1);
       part2 = 'We beseech You, hear us.';
    } else if (line.toLowerCase().endsWith('intercede for us.')) {
       part1 = line.substring(0, line.toLowerCase().lastIndexOf('intercede for us.')).trim();
       if (part1.endsWith(',')) part1 = part1.substring(0, part1.length - 1);
       part2 = 'Intercede for us.';
    }
    
    // Fallback for special lines
     if (part2.isEmpty && (line.startsWith('Let us pray') || line == 'Amen.')) {
       return Padding(
         padding: const EdgeInsets.symmetric(vertical: 16.0),
         child: Text(
           line,
           style: const TextStyle(
             color: Color(0xFF8B0000),
             fontWeight: FontWeight.bold,
             fontSize: 18,
             fontFamily: 'Serif',
           ),
         ),
       );
     }

    // Normal Line rendering - two column layout
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left column - Invocation
          Expanded(
            flex: 3,
            child: Text(
              part1,
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.grey[800],
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Right column - Response
          if (part2.isNotEmpty)
            Expanded(
              flex: 2,
              child: Text(
                part2,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Color(0xFFB8860B), // Dark goldenrod
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
