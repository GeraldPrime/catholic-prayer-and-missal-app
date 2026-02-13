import 'package:flutter/material.dart';

class ExaminationScreen extends StatelessWidget {
  const ExaminationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Examination of Conscience',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF2C0404).withOpacity(0.9), // Dark translucent
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF2C0404), Color(0xFF4A0E0E)], // Deep dark red/brown
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 100, 16, 32), // Add top padding for AppBar
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Intro Card
              Card(
                color: const Color(0xFFFFF8E7), // Light cream
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const Icon(Icons.psychology, size: 40, color: Color(0xFF8B0000)),
                      const SizedBox(height: 12),
                      const Text(
                        'Preparation for Confession',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8B0000),
                          fontFamily: 'Serif',
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Reflect on the Ten Commandments to open your heart to God\'s mercy.',
                        style: TextStyle(
                          fontSize: 16,
                          fontStyle: FontStyle.italic,
                          color: Colors.grey[800],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Commandments
              _buildCommandmentCard(
                context,
                '1. I am the Lord your God',
                'You shall not have strange gods before me.',
                [
                  'Have I denied the existence of God?',
                  'Have I doubted or denied the Faith?',
                  'Have I practiced superstition or occultism?',
                  'Have I despaired of God\'s mercy?',
                ],
              ),
              _buildCommandmentCard(
                context,
                '2. The Holy Name',
                'You shall not take the name of the Lord your God in vain.',
                [
                  'Have I used God\'s holy name irreverently?',
                  'Have I blasphemed God, the Virgin Mary, or the Saints?',
                  'Have I perjured myself under oath?',
                ],
              ),
              _buildCommandmentCard(
                context,
                '3. The Lord\'s Day',
                'Remember to keep holy the Lord\'s Day.',
                [
                  'Have I missed Mass on Sundays or Holy Days?',
                  'Have I done unnecessary servile work on Sunday?',
                ],
              ),
               _buildCommandmentCard(
                context,
                '4. Honor Parents',
                'Honor your father and your mother.',
                [
                  'Have I disobeyed my parents?',
                  'Have I neglected my duties to my family?',
                  'Have I treated my parents with disrespect?',
                ],
              ),
               _buildCommandmentCard(
                context,
                '5. Do Not Kill',
                'You shall not kill.',
                [
                  'Have I injured anyone via fighting or bad example?',
                  'Have I been angry or resentful?',
                  'Have I harbored hatred?',
                  'Have I had an abortion or encouraged one?',
                  'Have I abused alcohol or drugs?',
                ],
              ),
               _buildCommandmentCard(
                context,
                '6. Purity',
                'You shall not commit adultery.',
                [
                   'Have I committed adultery or fornication?',
                  'Have I used pornography?',
                  'Have I entertained impure thoughts or desires?',
                ],
              ),
               _buildCommandmentCard(
                context,
                '7. Stealing',
                'You shall not steal.',
                [
                  'Have I stolen anything?',
                  'Have I cheated in business or school?',
                  'Have I wasted time at work?',
                ],
              ),
               _buildCommandmentCard(
                context,
                '8. Truthfulness',
                'You shall not bear false witness against your neighbor.',
                [
                  'Have I lied?',
                  'Have I gossiped or slandered others?',
                  'Have I revealed secrets without due cause?',
                ],
              ),
               _buildCommandmentCard(
                context,
                '9. Purity of Intent',
                'You shall not covet your neighbor\'s wife.',
                [
                  'Have I looked at others with lust?',
                  'Have I allowed my heart to covet another\'s spouse?',
                ],
              ),
               _buildCommandmentCard(
                context,
                '10. Detachment',
                'You shall not covet your neighbor\'s goods.',
                [
                  'Have I been envious of another\'s possessions?',
                  'Have I been greedy?',
                ],
              ),


              const SizedBox(height: 24),
              
              // Act of Contrition
              Card(
                elevation: 6,
                color: const Color(0xFFFFFDD0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: Color(0xFFD4AF37), width: 2),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      const Text(
                        'Act of Contrition',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8B0000),
                          fontFamily: 'Serif',
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'O my God, I am heartily sorry for having offended Thee, and I detest all my sins because of thy just punishments, but most of all because they offend Thee, my God, who art all good and deserving of all my love. I firmly resolve with the help of Thy grace to sin no more and to avoid the near occasion of sin. Amen.',
                        style: TextStyle(
                          fontSize: 18, 
                          height: 1.6,
                          color: Colors.brown[900],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCommandmentCard(BuildContext context, String title, String subtitle, List<String> questions) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: Colors.white.withOpacity(0.95),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF8B0000),
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 14, color: Colors.grey[700]),
        ),
        childrenPadding: const EdgeInsets.all(16),
        children: questions.map((q) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.help_outline, size: 20, color: Colors.grey),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  q,
                  style: const TextStyle(fontSize: 16, height: 1.4),
                ),
              ),
            ],
          ),
        )).toList(),
      ),
    );
  }
}
