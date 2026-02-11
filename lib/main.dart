import 'package:flutter/material.dart';

void main() => runApp(AppEstudioFotografico());

class AppEstudioFotografico extends StatelessWidget {
  const AppEstudioFotografico({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Estudio Fotográfico', home: Fotografo());
  }
} // fin clase AppEstudioFotografico

class Fotografo extends StatelessWidget {
  const Fotografo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Estudio Fotográfico vale'),
        backgroundColor: const Color.fromARGB(255, 88, 88, 88),
        actions: [Icon(Icons.account_circle_rounded)],
      ), //Appbar
      drawer: Drawer(),
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center, // Centra la tarjeta verticalmente
          children: [
            // Tarjeta de Presentación
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                // Degradado Gris Rata (Claro a Oscuro)
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.grey[400]!, // Gris claro
                    Colors.grey[800]!, // Gris rata oscuro
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Avatar con imagen de asset local
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white24,
                    backgroundImage: AssetImage(
                      'assets/images/descarga.jpg',
                    ),
                  ),
                  const SizedBox(width: 20), // Espaciado horizontal
                  // Textos
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text(
                          'Valeria Herrera',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Gerente de Estudio fotográfico',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ); //center
  }
}
