import 'package:flutter/material.dart';

class DivineMercyScreen extends StatelessWidget {
  const DivineMercyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Divine Mercy Chaplet'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Intro Image or Icon
              const Center(
                child: Icon(
                  Icons.water_drop,
                  size: 64,
                  color: Color(0xFF8B0000),
                ),
              ),
              const SizedBox(height: 16),
              
              const Text(
                'How to Pray the Chaplet of Divine Mercy',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF8B0000),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Use ordinary rosary beads.',
                style: TextStyle(
                  color: Colors.grey[700],
                  fontStyle: FontStyle.italic,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              _buildSectionHeader(context, '1. Opening Prayers'),
              _buildPrayerCard(
                context,
                'Sign of the Cross',
                'In the name of the Father, and of the Son, and of the Holy Spirit. Amen.',
              ),
              _buildPrayerCard(
                context,
                'Optional Opening Prayer',
                'You expired, Jesus, but the source of life gushed forth for souls, and the ocean of mercy opened up for the whole world. O Fount of Life, unfathomable Divine Mercy, envelop the whole world and empty Yourself out upon us.',
              ),
              _buildPrayerCard(
                context,
                'Repeat 3 times',
                'O Blood and Water, which gushed forth from the Heart of Jesus as a fountain of Mercy for us, I trust in You!',
              ),

              const SizedBox(height: 16),
              _buildSectionHeader(context, '2. The Beginning'),
              _buildPrayerCard(
                context,
                'Our Father',
                'Our Father, Who art in heaven, hallowed be Thy Name. Thy Kingdom come. Thy Will be done, on earth as it is in Heaven. Give us this day our daily bread. And forgive us our trespasses, as we forgive those who trespass against us. And lead us not into temptation, but deliver us from evil. Amen.',
              ),
              _buildPrayerCard(
                context,
                'Hail Mary',
                'Hail Mary, full of grace, the Lord is with thee. Blessed art thou among women, and blessed is the fruit of thy womb, Jesus. Holy Mary, Mother of God, pray for us sinners, now and at the hour of our death. Amen.',
              ),
              _buildPrayerCard(
                context,
                "The Apostles' Creed",
                'I believe in God, the Father almighty, Creator of heaven and earth, and in Jesus Christ, His only Son, our Lord, who was conceived by the Holy Spirit, born of the Virgin Mary, suffered under Pontius Pilate, was crucified, died and was buried; He descended into hell; on the third day He rose again from the dead; He ascended into heaven, and is seated at the right hand of God the Father almighty; from there He will come to judge the living and the dead. I believe in the Holy Spirit, the holy catholic Church, the communion of saints, the forgiveness of sins, the resurrection of the body, and life everlasting. Amen.',
              ),

              const SizedBox(height: 16),
              _buildSectionHeader(context, '3. On the Five Large Beads'),
              _buildPrayerCard(
                context,
                'Eternal Father',
                'Eternal Father, I offer you the Body and Blood, Soul and Divinity of Your Dearly Beloved Son, Our Lord, Jesus Christ, in atonement for our sins and those of the whole world.',
              ),

              const SizedBox(height: 16),
              _buildSectionHeader(context, '4. On the Ten Small Beads'),
              _buildPrayerCard(
                context,
                'For the Sake of His Sorrowful Passion',
                'For the sake of His sorrowful Passion, have mercy on us and on the whole world.',
              ),

              const SizedBox(height: 16),
              _buildSectionHeader(context, '5. Concluding Prayer'),
              _buildPrayerCard(
                context,
                'Holy God (Repeat 3 times)',
                'Holy God, Holy Mighty One, Holy Immortal One, have mercy on us and on the whole world.',
              ),

              const SizedBox(height: 16),
              _buildSectionHeader(context, '6. Closing Prayer'),
              _buildPrayerCard(
                context,
                'Optional Closing Prayer',
                'Eternal God, in whom mercy is endless and the treasury of compassion — inexhaustible, look kindly upon us and increase Your mercy in us, that in difficult moments we might not despair nor become despondent, but with great confidence submit ourselves to Your holy will, which is Love and Mercy itself.',
              ),
              _buildPrayerCard(
                context,
                'Final Prayer (Optional)',
                'O greatly merciful God, Infinite Goodness, Today all mankind calls out from the abyss of its misery to Your mercy — to Your compassion, O God; and it is with its mighty voice of misery that it cries out.\n\nGracious God, do not reject the prayer of this earth’s exiles. O Lord, Goodness beyond our understanding, who are acquainted with our misery through and through, and know that by our own power we cannot ascend to You, we implore You: anticipate us with Your grace and keep on increasing Your mercy in us, that we may faithfully do Your holy will all through our life and at death’s hour.\n\nLet the omnipotence of Your mercy shield us from the darts of our salvation’s enemies, that we may with confidence, as Your children, await Your final coming — that day known to You alone. And we expect to obtain everything promised us by Jesus, in spite of all our wretchedness. For Jesus is our hope: through His merciful Heart, as through an open gate, we pass through to heaven. Amen.',
                subtitle: 'Final Prayer of the Divine Mercy Chaplet (St. Faustina)',
              ),
              _buildPrayerCard(
                context,
                'Final Aspiration',
                'Jesus, I trust in You.',
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: const Color(0xFF8B0000),
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildPrayerCard(BuildContext context, String title, String content, {String? subtitle}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey[600],
                ),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              content,
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
