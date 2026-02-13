import 'package:flutter/material.dart';

class CreedScreen extends StatelessWidget {
  const CreedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("The Apostles' Creed"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF8B0000),
                  width: 2,
                ),
              ),
              child: const Center(
                child: Text(
                  "The Apostles' Creed",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8B0000),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // English Version
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'English',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8B0000),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'I believe in God, the Father almighty, Creator of heaven and earth, and in Jesus Christ, His only Son, our Lord, who was conceived by the Holy Spirit, born of the Virgin Mary, suffered under Pontius Pilate, was crucified, died and was buried; He descended into hell; on the third day He rose again from the dead; He ascended into heaven, and is seated at the right hand of God the Father almighty; from there He will come to judge the living and the dead.\n\nI believe in the Holy Spirit, the holy catholic Church, the communion of saints, the forgiveness of sins, the resurrection of the body, and life everlasting.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Amen.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8B0000),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Nicene Creed Title
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF8B0000),
                  width: 2,
                ),
              ),
              child: const Center(
                child: Text(
                  'The Nicene Creed\n(Said During Mass)',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8B0000),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Nicene Creed - English Version
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'English',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8B0000),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'I believe in one God,\n'
                    'the Father almighty,\n'
                    'maker of heaven and earth,\n'
                    'of all things visible and invisible.\n\n'
                    'I believe in one Lord Jesus Christ,\n'
                    'the Only Begotten Son of God,\n'
                    'born of the Father before all ages.\n'
                    'God from God, Light from Light,\n'
                    'true God from true God,\n'
                    'begotten, not made, consubstantial with the Father;\n'
                    'through him all things were made.\n'
                    'For us men and for our salvation\n'
                    'he came down from heaven,\n'
                    'and by the Holy Spirit was incarnate of the Virgin Mary,\n'
                    'and became man.\n\n'
                    'For our sake he was crucified under Pontius Pilate,\n'
                    'he suffered death and was buried,\n'
                    'and rose again on the third day\n'
                    'in accordance with the Scriptures.\n'
                    'He ascended into heaven\n'
                    'and is seated at the right hand of the Father.\n'
                    'He will come again in glory\n'
                    'to judge the living and the dead\n'
                    'and his kingdom will have no end.\n\n'
                    'I believe in the Holy Spirit,\n'
                    'the Lord, the giver of life,\n'
                    'who proceeds from the Father and the Son,\n'
                    'who with the Father and the Son\n'
                    'is adored and glorified,\n'
                    'who has spoken through the prophets.\n\n'
                    'I believe in one, holy, catholic and apostolic Church.\n'
                    'I confess one Baptism for the forgiveness of sins\n'
                    'and I look forward to the resurrection of the dead\n'
                    'and the life of the world to come.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      height: 1.8,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Amen.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8B0000),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Nicene Creed - Latin Version
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Latin',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8B0000),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Credo in unum Deum,\n'
                    'Patrem omnipotentem,\n'
                    'factorem caeli et terrae,\n'
                    'visibilium omnium et invisibilium.\n\n'
                    'Et in unum Dominum Iesum Christum,\n'
                    'Filium Dei unigenitum,\n'
                    'et ex Patre natum ante omnia saecula.\n'
                    'Deum de Deo, lumen de lumine,\n'
                    'Deum verum de Deo vero,\n'
                    'genitum, non factum, consubstantialem Patri:\n'
                    'per quem omnia facta sunt.\n'
                    'Qui propter nos homines et propter nostram salutem\n'
                    'descendit de caelis.\n'
                    'Et incarnatus est de Spiritu Sancto\n'
                    'ex Maria Virgine,\n'
                    'et homo factus est.\n\n'
                    'Crucifixus etiam pro nobis sub Pontio Pilato;\n'
                    'passus et sepultus est,\n'
                    'et resurrexit tertia die,\n'
                    'secundum Scripturas,\n'
                    'et ascendit in caelum,\n'
                    'sedet ad dexteram Patris.\n'
                    'Et iterum venturus est cum gloria,\n'
                    'iudicare vivos et mortuos,\n'
                    'cuius regni non erit finis.\n\n'
                    'Et in Spiritum Sanctum,\n'
                    'Dominum et vivificantem:\n'
                    'qui ex Patre Filioque procedit.\n'
                    'Qui cum Patre et Filio\n'
                    'simul adoratur et conglorificatur:\n'
                    'qui locutus est per prophetas.\n\n'
                    'Et unam, sanctam, catholicam et apostolicam Ecclesiam.\n'
                    'Confiteor unum baptisma in remissionem peccatorum.\n'
                    'Et expecto resurrectionem mortuorum,\n'
                    'et vitam venturi saeculi.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      height: 1.8,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Amen.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8B0000),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Closing
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF8B0000),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'Lord, I believe; help my unbelief',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
