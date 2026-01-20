import 'package:flutter/material.dart';

// 1. EL MODELO (La estructura de la hoja de papel)
class OrdenTrabajo {
  String cliente;
  String motoModelo;
  String falla;
  String estado; // "Pendiente", "En Proceso", "Terminado"

  OrdenTrabajo({
    required this.cliente,
    required this.motoModelo,
    required this.falla,
    this.estado = "Pendiente",
  });
}

class OrdenesPage extends StatefulWidget {
  const OrdenesPage({super.key});

  @override
  State<OrdenesPage> createState() => _OrdenesPageState();
}

class _OrdenesPageState extends State<OrdenesPage> {
  // Lista temporal de órdenes (Simulando tu patio de taller)
  final List<OrdenTrabajo> _ordenes = [
    OrdenTrabajo(
      cliente: "Juan Perez",
      motoModelo: "Yamaha R15",
      falla: "Cambio de Aceite",
    ),
    OrdenTrabajo(
      cliente: "Ana Lopez",
      motoModelo: "Italika 125",
      falla: "No arranca",
      estado: "En Proceso",
    ),
  ];

  // Controladores para el formulario
  final _clienteCtrl = TextEditingController();
  final _motoCtrl = TextEditingController();
  final _fallaCtrl = TextEditingController();

  // Función para guardar una nueva orden
  void _crearOrden() {
    if (_clienteCtrl.text.isNotEmpty && _motoCtrl.text.isNotEmpty) {
      setState(() {
        _ordenes.add(
          OrdenTrabajo(
            cliente: _clienteCtrl.text,
            motoModelo: _motoCtrl.text,
            falla: _fallaCtrl.text,
          ),
        );
      });
      Navigator.pop(context); // Cierra la ventana flotante
      _limpiarFormulario();
    }
  }

  void _limpiarFormulario() {
    _clienteCtrl.clear();
    _motoCtrl.clear();
    _fallaCtrl.clear();
  }

  // Función para cambiar el color según el estado
  Color _colorEstado(String estado) {
    switch (estado) {
      case "Terminado":
        return Colors.green;
      case "En Proceso":
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  // Ventana flotante para agregar datos
  void _mostrarFormulario() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Nueva Orden de Servicio"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _clienteCtrl,
              decoration: const InputDecoration(
                labelText: "Nombre del Cliente",
                icon: Icon(Icons.person),
              ),
            ),
            TextField(
              controller: _motoCtrl,
              decoration: const InputDecoration(
                labelText: "Moto (Marca/Modelo)",
                icon: Icon(Icons.motorcycle),
              ),
            ),
            TextField(
              controller: _fallaCtrl,
              decoration: const InputDecoration(
                labelText: "Falla Reportada",
                icon: Icon(Icons.warning),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: _crearOrden,
            child: const Text("INGRESAR MOTO"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Control de Taller")),

      // EL BOTÓN FLOTANTE (+)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _mostrarFormulario,
        label: const Text("Nueva Orden"),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.orange,
      ),

      body: ListView.builder(
        itemCount: _ordenes.length,
        itemBuilder: (context, index) {
          final orden = _ordenes[index];
          return Card(
            margin: const EdgeInsets.all(10),
            // Borde izquierdo de color según estado (Semáforo visual)
            shape: Border(
              left: BorderSide(color: _colorEstado(orden.estado), width: 5),
            ),
            child: ListTile(
              title: Text(
                orden.motoModelo,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Cliente: ${orden.cliente}"),
                  Text(
                    "Falla: ${orden.falla}",
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              trailing: PopupMenuButton<String>(
                onSelected: (nuevoEstado) {
                  setState(() => orden.estado = nuevoEstado);
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: "Pendiente",
                    child: Text("🔴 Pendiente"),
                  ),
                  const PopupMenuItem(
                    value: "En Proceso",
                    child: Text("🟡 En Proceso"),
                  ),
                  const PopupMenuItem(
                    value: "Terminado",
                    child: Text("🟢 Terminado"),
                  ),
                ],
                child: Chip(
                  label: Text(orden.estado),
                  backgroundColor: newMethod(orden),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ignore: deprecated_member_use
  Color newMethod(OrdenTrabajo orden) =>
      _colorEstado(orden.estado).withOpacity(0.2);
}
