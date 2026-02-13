import 'package:flutter/material.dart';
import '../services/readings_service.dart';
import '../widgets/cross_logo.dart';

class MissalScreen extends StatefulWidget {
  const MissalScreen({super.key});

  @override
  State<MissalScreen> createState() => _MissalScreenState();
}

class _MissalScreenState extends State<MissalScreen> {
  DateTime _selectedDate = DateTime.now();
  DailyReading? _dailyReading;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadReadings();
  }

  Future<void> _loadReadings() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final reading = await ReadingsService.getReadingsForDate(_selectedDate);
      setState(() {
        _dailyReading = reading;
        _isLoading = false;
        if (reading == null) {
          if (ReadingsService.isFailedDay(_selectedDate)) {
            _errorMessage =
                'Readings for this special feast day are not available.';
          } else if (_selectedDate.year != 2026) {
            _errorMessage = 'Readings are only available for 2026.';
          } else {
            _errorMessage = 'No readings found for this date.';
          }
        }
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Failed to load readings.';
      });
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2026, 1, 1),
      lastDate: DateTime(2026, 12, 31),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).colorScheme.secondary,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      _loadReadings();
    }
  }

  String _formatDisplayDate(DateTime date) {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final weekday = weekdays[date.weekday - 1];
    final month = months[date.month - 1];
    return '$weekday, $month ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CrossLogo(size: 24, color: Color(0xFFB22222)),
            const SizedBox(width: 8),
            const Text('Daily Mass Readings'),
          ],
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header section
                  _buildHeader(context),

                  // Readings section
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (_errorMessage != null)
                          _buildErrorMessage()
                        else if (_dailyReading != null)
                          ..._buildReadings(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.grey.shade100, Colors.grey.shade200],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        child: Column(
          children: [
            // Cross logo
            const CrossLogo(size: 40, color: Color(0xFFB22222)),
            const SizedBox(height: 12),

            // Title
            const Text(
              'DAILY MASS READINGS',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),

            // Subtitle
            const Text(
              'Roman Missal 2026',
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 16),

            // Date picker button
            InkWell(
              onTap: () => _selectDate(context),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.calendar_today, size: 18, color: secondaryColor),
                    const SizedBox(width: 10),
                    Text(
                      _formatDisplayDate(_selectedDate),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Liturgical day
            if (_dailyReading != null &&
                _dailyReading!.liturgicalDay.isNotEmpty &&
                _dailyReading!.liturgicalDay != 'Daily Readings') ...[
              const SizedBox(height: 16),
              Text(
                _dailyReading!.liturgicalDay.toUpperCase(),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: secondaryColor,
                  letterSpacing: 0.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],

            // Lectionary number
            if (_dailyReading != null &&
                _dailyReading!.lectionaryNumber.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                'Lectionary: ${_dailyReading!.lectionaryNumber}',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildErrorMessage() {
    return Card(
      color: Colors.orange.shade50,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Icon(Icons.info_outline, size: 48, color: Colors.orange.shade700),
            const SizedBox(height: 16),
            Text(
              _errorMessage!,
              style: TextStyle(fontSize: 16, color: Colors.orange.shade900),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildReadings() {
    final widgets = <Widget>[];
    final reading = _dailyReading!;

    // First Reading
    if (reading.firstReading != null) {
      widgets.add(
        _buildReadingSection(
          reading.firstReading!,
          'First Reading',
          Icons.menu_book,
          'The Word of the Lord.',
          'Thanks be to God.',
        ),
      );
    }

    // Responsorial Psalm
    if (reading.responsorialPsalm != null) {
      widgets.add(_buildPsalmSection(reading.responsorialPsalm!));
    }

    // Second Reading (if available)
    if (reading.secondReading != null) {
      widgets.add(
        _buildReadingSection(
          reading.secondReading!,
          'Second Reading',
          Icons.menu_book,
          'The Word of the Lord.',
          'Thanks be to God.',
        ),
      );
    }

    // Alleluia
    if (reading.alleluia != null) {
      widgets.add(_buildAlleluiaSection(reading.alleluia!));
    }

    // Gospel
    if (reading.gospel != null) {
      widgets.add(_buildGospelSection(reading.gospel!));
    }

    return widgets;
  }

  Widget _buildReadingSection(
    Reading reading,
    String title,
    IconData icon,
    String closing,
    String response,
  ) {
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: secondaryColor.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, size: 20, color: secondaryColor),
                const SizedBox(width: 10),
                Text(
                  title.toUpperCase(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    letterSpacing: 1,
                    color: secondaryColor,
                  ),
                ),
              ],
            ),
          ),

          // Bible reference
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(
              reading.reference,
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.grey.shade600,
              ),
            ),
          ),

          // Reading text
          Padding(
            padding: const EdgeInsets.all(16),
            child: _buildFormattedText(reading.text),
          ),

          // Closing and response
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  closing,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  response,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: secondaryColor,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPsalmSection(Reading reading) {
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.music_note, size: 20, color: Colors.green.shade700),
                const SizedBox(width: 10),
                Text(
                  'RESPONSORIAL PSALM',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    letterSpacing: 1,
                    color: Colors.green.shade700,
                  ),
                ),
              ],
            ),
          ),

          // Bible reference
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(
              reading.reference,
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.grey.shade600,
              ),
            ),
          ),

          // Psalm text
          Padding(
            padding: const EdgeInsets.all(16),
            child: _buildPsalmText(reading.text, secondaryColor),
          ),
        ],
      ),
    );
  }

  Widget _buildAlleluiaSection(Reading reading) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.amber.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.celebration, size: 20, color: Colors.amber.shade800),
                const SizedBox(width: 8),
                Text(
                  'ALLELUIA',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                    color: Colors.amber.shade900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              reading.reference,
              style: TextStyle(
                fontSize: 13,
                fontStyle: FontStyle.italic,
                color: Colors.amber.shade700,
              ),
            ),
            const SizedBox(height: 12),
            _buildFormattedText(reading.text, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _buildGospelSection(Reading reading) {
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with gradient
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.amber.shade100, Colors.amber.shade200],
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.auto_stories,
                  size: 20,
                  color: Colors.amber.shade900,
                ),
                const SizedBox(width: 10),
                Text(
                  'GOSPEL',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    letterSpacing: 1,
                    color: Colors.amber.shade900,
                  ),
                ),
              ],
            ),
          ),

          // Bible reference
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(
              reading.reference,
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.grey.shade600,
              ),
            ),
          ),

          // Gospel acclamation
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              children: [
                Text(
                  'A reading from the holy Gospel according to ${_extractGospelAuthor(reading.reference)}',
                  style: const TextStyle(
                    fontStyle: FontStyle.italic,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  'Glory to you, O Lord.',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: secondaryColor,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // Gospel text
          Padding(
            padding: const EdgeInsets.all(16),
            child: _buildFormattedText(reading.text),
          ),

          // Gospel closing
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'The Gospel of the Lord.',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Praise to you, Lord Jesus Christ.',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: secondaryColor,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormattedText(
    String text, {
    TextAlign textAlign = TextAlign.left,
  }) {
    final paragraphs = text.split('\n');

    return Column(
      crossAxisAlignment: textAlign == TextAlign.center
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: paragraphs.map((paragraph) {
        if (paragraph.trim().isEmpty) {
          return const SizedBox(height: 8);
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            paragraph,
            style: const TextStyle(
              fontSize: 16,
              height: 1.6,
              letterSpacing: 0.2,
            ),
            textAlign: textAlign,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPsalmText(String text, Color responseColor) {
    final lines = text.split('\n');
    final widgets = <Widget>[];

    for (var line in lines) {
      if (line.trim().isEmpty) {
        widgets.add(const SizedBox(height: 8));
      } else if (line.startsWith('R.') || line.startsWith('R ')) {
        widgets.add(
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              color: responseColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: responseColor.withValues(alpha: 0.3)),
            ),
            child: Text(
              line,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                color: responseColor,
                height: 1.5,
              ),
            ),
          ),
        );
      } else {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              line,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                letterSpacing: 0.2,
              ),
            ),
          ),
        );
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }

  String _extractGospelAuthor(String reference) {
    final parts = reference.split(' ');
    if (parts.isNotEmpty) {
      return parts[0];
    }
    return 'the Lord';
  }
}
