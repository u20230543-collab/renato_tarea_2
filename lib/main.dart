import 'package:flutter/material.dart';

void main() {
  runApp(const MiCardApp());
}

class MiCardApp extends StatelessWidget {
  const MiCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blueGrey,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // 1. Foto de perfil circular
              const CircleAvatar(
                radius: 50.0,
                backgroundImage: AssetImage('imagenes/rena_to.jpeg'),
              ),

              // 2. Texto con tu nombre (Cambiado a un tono oscuro para contraste)
              const Text(
                'Renato Morales',
                style: TextStyle(
                  fontFamily: 'SztyletBold',
                  fontSize: 40.0,
                  color: Colors.white, // Cambiado de white a un tono visible
                  fontWeight: FontWeight.bold,
                ),
              ),

              // 3. Texto con la profesión / carrera
              Text(
                'Visual Designer',
                style: TextStyle(
                  fontSize: 18.0,
                  color: Colors.black54, // Tono oscuro para resaltar
                  letterSpacing: 2.5,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // 4. Línea horizontal separadora
              SizedBox(
                height: 20.0,
                width: 150.0,
                child: Divider(
                  color: Colors.blueGrey,
                ),
              ),

              // 5. Card de Teléfono
              Card(
                margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.phone,
                    color: Colors.black45, // Ícono visible
                  ),
                  title: Text(
                    '+503 7859 3550',
                    style: TextStyle(
                      color: Colors.black45, // Texto visible
                      fontSize: 18.0,
                    ),
                  ),
                ),
              ),

              // 6. Card de Correo Electrónico
              Card(
                margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.email,
                    color: Colors.black45, // Ícono visible
                  ),
                  title: Text(
                    'tatodesign189@gmail.com',
                    style: TextStyle(
                      color: Colors.black45, // Texto visible
                      fontSize: 16.0, // Ajustado para evitar desbordamientos
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}