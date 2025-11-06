import 'package:flutter/material.dart';

class AgendarCitaPage extends StatefulWidget {
  final List<String> mascotas;
  const AgendarCitaPage({super.key, required this.mascotas});

  @override
  State<AgendarCitaPage> createState() => _AgendarCitaPageState();
}

class _AgendarCitaPageState extends State<AgendarCitaPage> {
  String? mascotaSeleccionada;
  String? tipoCita;
  DateTime? fechaSeleccionada;
  TimeOfDay? horaSeleccionada;
  final TextEditingController notasController = TextEditingController();

  final List<String> tiposCita = [
    'Tratamiento',
    'Estética',
    'Vacunas',
    'Consulta'
  ];

  Future<void> seleccionarFecha(BuildContext context) async {
    final DateTime? fecha = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2025),
      lastDate: DateTime(2026),
    );

    if (fecha != null) {
      setState(() {
        fechaSeleccionada = fecha;
      });
    }
  }

  Future<void> seleccionarHora(BuildContext context) async {
    final TimeOfDay? hora = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (hora != null) {
      setState(() {
        horaSeleccionada = hora;
      });
    }
  }

  void confirmarCita() {
    if (mascotaSeleccionada == null ||
        tipoCita == null ||
        fechaSeleccionada == null ||
        horaSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Por favor completa todos los campos")),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            "Cita confirmada para ${mascotaSeleccionada!} el ${fechaSeleccionada!.day}/${fechaSeleccionada!.month}/${fechaSeleccionada!.year} a las ${horaSeleccionada!.format(context)}"),
      ),
    );

    setState(() {
      mascotaSeleccionada = null;
      tipoCita = null;
      fechaSeleccionada = null;
      horaSeleccionada = null;
      notasController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Agendar Cita"),
        backgroundColor: Colors.teal,
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.teal),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CircleAvatar(radius: 30, backgroundColor: Colors.white),
                  SizedBox(height: 10),
                  Text("Menú Veterinaria",
                      style: TextStyle(color: Colors.white, fontSize: 18)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.pets, color: Colors.teal),
              title: const Text("Mis Mascotas"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.calendar_today, color: Colors.teal),
              title: const Text("Citas"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.teal),
              title: const Text("Configuración"),
              onTap: () {},
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Selecciona tu mascota",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: mascotaSeleccionada,
                hint: const Text("Elige una mascota"),
                items: widget.mascotas
                    .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                    .toList(),
                onChanged: (valor) => setState(() {
                  mascotaSeleccionada = valor;
                }),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                ),
              ),
              const SizedBox(height: 20),

              const Text("Tipo de cita",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: tipoCita,
                hint: const Text("Selecciona el tipo"),
                items: tiposCita
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (valor) => setState(() => tipoCita = valor),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                ),
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.calendar_today),
                      label: Text(fechaSeleccionada == null
                          ? "Elegir fecha"
                          : "${fechaSeleccionada!.day}/${fechaSeleccionada!.month}/${fechaSeleccionada!.year}"),
                      onPressed: () => seleccionarFecha(context),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal.shade400),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.access_time),
                      label: Text(horaSeleccionada == null
                          ? "Elegir hora"
                          : horaSeleccionada!.format(context)),
                      onPressed: () => seleccionarHora(context),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal.shade400),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              TextField(
                controller: notasController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: "Notas adicionales",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none),
                ),
              ),

              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  onPressed: confirmarCita,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 60, vertical: 14),
                  ),
                  child: const Text(
                    "Confirmar Cita",
                    style: TextStyle(fontSize: 18, color: Colors.white),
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