import 'package:flutter/material.dart';
import './login.dart';
import './registro_mascota.dart';
import './registro_usuario.dart';
import './agendar_cita.dart';

void main() {
  runApp(const MyApp());
}

final List<String> mascotas = [];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Veterinaria App',
      theme: ThemeData(primarySwatch: Colors.teal),
      //home: LoginPage(),
      //home: RegistrarUsuarioPage(),
      //home: AgendarCitaPage(mascotas: mascotas),
      home: RegistrarMascotaPage(),
    );
  }
}
