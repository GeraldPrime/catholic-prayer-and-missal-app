import 'package:flutter/material.dart';

class GloriaScreen extends StatelessWidget {
  const GloriaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Gloria in Excelsis Deo'),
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
                  'Gloria in Excelsis Deo',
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
                    'Glory to God in the highest,\n'
                    'and on earth peace to people of good will.\n\n'
                    'We praise you,\n'
                    'we bless you,\n'
                    'we adore you,\n'
                    'we glorify you,\n'
                    'we give you thanks for your great glory,\n'
                    'Lord God, heavenly King,\n'
                    'O God, almighty Father.\n\n'
                    'Lord Jesus Christ, Only Begotten Son,\n'
                    'Lord God, Lamb of God, Son of the Father,\n'
                    'you take away the sins of the world,\n'
                    '    have mercy on us;\n'
                    'you take away the sins of the world,\n'
                    '    receive our prayer;\n'
                    'you are seated at the right hand of the Father,\n'
                    '    have mercy on us.\n\n'
                    'For you alone are the Holy One,\n'
                    'you alone are the Lord,\n'
                    'you alone are the Most High,\n'
                    'Jesus Christ,\n'
                    'with the Holy Spirit,\n'
                    'in the glory of God the Father.',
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

            // Latin Version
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
                    'Gloria in excelsis Deo\n'
                    'et in terra pax hominibus bonae voluntatis.\n\n'
                    'Laudamus te,\n'
                    'benedicimus te,\n'
                    'adoramus te,\n'
                    'glorificamus te,\n'
                    'gratias agimus tibi propter magnam gloriam tuam,\n'
                    'Domine Deus, Rex caelestis,\n'
                    'Deus Pater omnipotens.\n\n'
                    'Domine Fili unigenite, Iesu Christe,\n'
                    'Domine Deus, Agnus Dei, Filius Patris,\n'
                    'qui tollis peccata mundi,\n'
                    '    miserere nobis;\n'
                    'qui tollis peccata mundi,\n'
                    '    suscipe deprecationem nostram;\n'
                    'qui sedes ad dexteram Patris,\n'
                    '    miserere nobis.\n\n'
                    'Quoniam tu solus Sanctus,\n'
                    'tu solus Dominus,\n'
                    'tu solus Altissimus,\n'
                    'Iesu Christe,\n'
                    'cum Sancto Spiritu:\n'
                    'in gloria Dei Patris.',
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
                  'Glory to God in the highest',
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
