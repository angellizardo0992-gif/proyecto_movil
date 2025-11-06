import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class RegistrarMascotaPage extends StatefulWidget {
  const RegistrarMascotaPage({super.key});

  @override
  State<RegistrarMascotaPage> createState() => _RegistrarMascotaPageState();
}

class _RegistrarMascotaPageState extends State<RegistrarMascotaPage> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController especieController = TextEditingController();
  final TextEditingController edadController = TextEditingController();
  final TextEditingController razaController = TextEditingController();
  final TextEditingController sexoController = TextEditingController();
  final TextEditingController descripcionController = TextEditingController();

  File? imagenMascota;
  final ImagePicker picker = ImagePicker();
  Future<void> seleccionarImagen() async {
    final XFile? imagen = await picker.pickImage(source: ImageSource.gallery);
    if (imagen != null) {
      setState(() {
        imagenMascota = File(imagen.path);
      });
    }
  }
  void guardarMascota() {
    debugPrint('Nombre: ${nombreController.text}');
    debugPrint('Especie: ${especieController.text}');
    debugPrint('Edad: ${edadController.text}');
    debugPrint('Raza: ${razaController.text}');
    debugPrint('Sexo: ${sexoController.text}');
    debugPrint('Descripción: ${descripcionController.text}');
    debugPrint('Imagen: ${imagenMascota?.path ?? "Sin imagen"}');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mascota registrada correctamente 🐕')),
    );

    nombreController.clear();
    especieController.clear();
    edadController.clear();
    razaController.clear();
    sexoController.clear();
    descripcionController.clear();
    setState(() => imagenMascota = null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar Mascota'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: seleccionarImagen,
              child: CircleAvatar(
                radius: 80,
                backgroundColor: Colors.teal.shade100,
                backgroundImage:
                imagenMascota != null ? FileImage(imagenMascota!) : null,
                child: imagenMascota == null
                    ? const Icon(Icons.add_a_photo,
                    size: 50, color: Colors.white70)
                    : null,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Toca el círculo para agregar una foto',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),

            _buildCampo('Nombre', nombreController, Icons.pets),
            const SizedBox(height: 15),
            _buildCampo('Especie', especieController, Icons.category),
            const SizedBox(height: 15),
            _buildCampo('Edad', edadController, Icons.cake, tipo: TextInputType.number),
            const SizedBox(height: 15),
            _buildCampo('Raza', razaController, Icons.biotech),
            const SizedBox(height: 15),
            _buildCampo('Sexo', sexoController, Icons.wc),
            const SizedBox(height: 15),
            _buildCampo('Descripción', descripcionController, Icons.notes,
                maxLines: 3),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: guardarMascota,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: const Icon(Icons.save, color: Colors.white),
                label: const Text(
                  'Guardar Mascota',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildCampo(String label, TextEditingController controller, IconData icon,
      {TextInputType tipo = TextInputType.text, int maxLines = 1}) {
    return TextField(
      controller: controller,
      keyboardType: tipo,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.teal),
        filled: true,
        fillColor: Colors.white,
        contentPadding:
        const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
