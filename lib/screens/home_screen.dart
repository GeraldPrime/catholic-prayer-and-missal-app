import 'package:flutter/material.dart';
import 'act_of_contrition_screen.dart';
import 'angelus_screen.dart';
import 'creed_screen.dart';
import 'gloria_screen.dart';
import 'grace_before_meals_screen.dart';
import 'guardian_angel_screen.dart';
import 'memorare_screen.dart';
import 'missal_screen.dart';
import 'prayer_screen.dart';
import 'rosary_screen.dart';
import 'divine_mercy_screen.dart';
import 'examination_screen.dart';
import 'litany_screen.dart';
import '../widgets/cross_logo.dart';
import '../utils/app_update_checker.dart';
import '../models/prayer_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Check for updates 2 seconds after the screen loads
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        AppUpdateChecker.checkForUpdate(context);
      }
    });
  }

  String _getPrayerPreview(String prayerId) {
    if (PrayerData.prayers.containsKey(prayerId)) {
      String content = PrayerData.prayers[prayerId]['content'];
      // Get first line and limit to ~50 characters
      List<String> lines = content.trim().split('\n').where((line) => line.trim().isNotEmpty).toList();
      String firstLine = lines.isNotEmpty ? lines[0].trim() : '';
      if (firstLine.length > 50) {
        return '${firstLine.substring(0, 47)}...';
      }
      return firstLine;
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CrossLogo(size: 28, color: Color(0xFFB22222)),
            const SizedBox(width: 10),
            const Text('Catholic Prayers And Missal'),
          ],
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Dark header section
            _buildHeader(context),

            // Content section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),

                  // Today's Mass Readings Card
                  _buildMainOption(
                    context,
                    title: "Today's Mass Readings",
                    subtitle: 'Readings for the Holy Mass of the day',
                    icon: Icons.calendar_today,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MissalScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 24),
                  Text(
                    'Prayers & Devotions',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Prayer options
                  _buildPrayerOption(
                    context,
                    title: 'Prayer to Saint Michael',
                    icon: Icons.shield,
                    onTap: () => _navigateToPrayer(context, 'st_michael'),
                    prayerId: 'st_michael',
                  ),
                  _buildPrayerOption(
                    context,
                    title: 'Litany of the Blessed Virgin Mary',
                    icon: Icons.favorite,
                    onTap: () => _navigateToPrayer(context, 'litany_bvm'),
                    prayerId: 'litany_bvm',
                  ),
                  _buildPrayerOption(
                    context,
                    title: 'The Holy Rosary',
                    icon: Icons.data_usage,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RosaryScreen(),
                        ),
                      );
                    },
                  ),
                  _buildPrayerOption(
                    context,
                    title: 'Divine Mercy Chaplet',
                    icon: Icons.water_drop,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DivineMercyScreen(),
                        ),
                      );
                    },
                  ),
                  _buildPrayerOption(
                    context,
                    title: "The Apostles' Creed",
                    icon: Icons.menu_book,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CreedScreen(),
                        ),
                      );
                    },
                  ),
                  _buildPrayerOption(
                    context,
                    title: "Act of Contrition",
                    icon: Icons.volunteer_activism,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ActOfContritionScreen(),
                        ),
                      );
                    },
                  ),
                  _buildPrayerOption(
                    context,
                    title: "The Angelus",
                    icon: Icons.notifications_active,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AngelusScreen(),
                        ),
                      );
                    },
                  ),
                  _buildPrayerOption(
                    context,
                    title: "Gloria in Excelsis Deo",
                    icon: Icons.music_note,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const GloriaScreen(),
                        ),
                      );
                    },
                  ),
                  _buildPrayerOption(
                    context,
                    title: "Grace Before Meals",
                    icon: Icons.restaurant,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const GraceBeforeMealsScreen(),
                        ),
                      );
                    },
                  ),
                  _buildPrayerOption(
                    context,
                    title: "Prayer to Guardian Angel",
                    icon: Icons.security,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const GuardianAngelScreen(),
                        ),
                      );
                    },
                  ),
                  _buildPrayerOption(
                    context,
                    title: "The Memorare",
                    icon: Icons.diversity_1,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MemorareScreen(),
                        ),
                      );
                    },
                  ),
                  _buildPrayerOption(
                    context,
                    title: "The Morning Offering",
                    icon: Icons.wb_sunny,
                    onTap: () => _navigateToPrayer(context, 'morning_offering'),
                    prayerId: 'morning_offering',
                  ),
                  _buildPrayerOption(
                    context,
                    title: "Anima Christi",
                    icon: Icons.water_drop_outlined,
                    onTap: () => _navigateToPrayer(context, 'anima_christi'),
                    prayerId: 'anima_christi',
                  ),
                  _buildPrayerOption(
                    context,
                    title: "Come, Holy Spirit",
                    icon: Icons.local_fire_department,
                    onTap: () => _navigateToPrayer(context, 'come_holy_spirit'),
                    prayerId: 'come_holy_spirit',
                  ),
                  _buildPrayerOption(
                    context,
                    title: "Prayer of St. Francis",
                    icon: Icons.handshake,
                    onTap: () => _navigateToPrayer(context, 'st_francis'),
                    prayerId: 'st_francis',
                  ),
                  _buildPrayerOption(
                    context,
                    title: "Litany of the Saints",
                    icon: Icons.groups,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const LitanyScreen(prayerId: 'litany_saints'),
                        ),
                      );
                    },
                    prayerId: 'litany_saints',
                  ),
                  _buildPrayerOption(
                    context,
                    title: "Examination of Conscience",
                    icon: Icons.list_alt,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ExaminationScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 40),

                  // Footer - Ad Majorem Dei Gloriam
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 24,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.church,
                          size: 32,
                          color: Color(0xFF8B0000),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Ad Majorem Dei Gloriam',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Serif',
                            color: Color(0xFF8B0000),
                            letterSpacing: 0.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'For the Greater Glory of God',
                          style: TextStyle(
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                            color: Colors.grey[600],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 220,
      decoration: const BoxDecoration(
        // Gradient fallback - replace with image when available
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF8B4513), // Saddle brown
            Color(0xFF5D3A1A), // Darker brown
            Color(0xFF3D2512), // Deep brown
          ],
        ),
        // To use an image, uncomment this and add image to assets/images/:
        // image: DecorationImage(
        //   image: AssetImage('assets/images/missal_bg.jpg'),
        //   fit: BoxFit.cover,
        // ),
      ),
      child: Stack(
        children: [
          // Dark overlay for text readability
          Container(
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
            ),
          ),
          // Content
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Title
                  const Text(
                    'Catholic Prayers And Missal',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                      shadows: [
                        Shadow(
                          offset: Offset(1, 1),
                          blurRadius: 3,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const Text(
                    '& 2026 Roman Missal',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                      shadows: [
                        Shadow(
                          offset: Offset(1, 1),
                          blurRadius: 3,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),

                  // Subtitle
                  Text(
                    'Catholic Prayer Devotion',
                    style: TextStyle(color: Colors.grey[300], fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainOption(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFA52A2A), // Lighter burgundy (top)
            Color(0xFF8B1A1A), // Deep burgundy (bottom)
            Color(0xFF601010), // Very dark burgundy/brown
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
          // Inner highlight to give depth (gold/light red hint)
          BoxShadow(
            color: const Color(0xFFD2691E).withValues(alpha: 0.1),
            blurRadius: 1,
            spreadRadius: 0,
            offset: const Offset(0, 1),
          ),
        ],
        border: Border.all(
          color: const Color(
            0xFFD2691E,
          ).withValues(alpha: 0.3), // Subtle gold/bronze border
          width: 1,
        ),
      ),
      child: Material(
        color: Colors
            .transparent, // Required for InkWell to work on top of Container
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 32.0,
              horizontal: 24.0,
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 48,
                    color: const Color(0xFFE5CC80),
                  ), // Gold-ish icon
                ),
                const SizedBox(height: 16),
                Text(
                  title.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                    fontFamily:
                        'Serif', // Fallback to serif for more traditional look
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPrayerOption(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    String? prayerId,
  }) {
    String previewText = prayerId != null ? _getPrayerPreview(prayerId) : '';

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF8B0000).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: const Color(0xFF8B0000), size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    if (previewText.isNotEmpty)
                      Text(
                        previewText,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                          fontStyle: FontStyle.italic,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToPrayer(BuildContext context, String prayerId) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PrayerScreen(prayerId: prayerId)),
    );
  }
}
