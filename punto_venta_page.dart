// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

// Definimos qué es una Refacción (Modelo de datos)
class Refaccion {
  final String nombre;
  final double precio;
  final IconData icono;

  Refaccion(this.nombre, this.precio, this.icono);
}

class PuntoVentaPage extends StatefulWidget {
  const PuntoVentaPage({super.key});

  @override
  State<PuntoVentaPage> createState() => _PuntoVentaPageState();
}

class _PuntoVentaPageState extends State<PuntoVentaPage> {
  // 1. EL INVENTARIO (Tu estantería virtual)
  final List<Refaccion> _catalogo = [
    Refaccion("Aceite 4T Sintético", 180.00, Icons.oil_barrel),
    Refaccion("Bujía NGK", 85.00, Icons.bolt),
    Refaccion("Filtro de Aire", 120.00, Icons.air),
    Refaccion("Balatas Delanteras", 250.00, Icons.disc_full),
    Refaccion("Kit de Arrastre", 1200.00, Icons.settings),
    Refaccion("Limpieza Carburador", 450.00, Icons.cleaning_services),
  ];

  // 2. EL CARRITO (Lo que el cliente va a comprar)
  final List<Refaccion> _carrito = [];

  // Función para calcular el total
  double get _totalVenta => _carrito.fold(0, (sum, item) => sum + item.precio);

  void _agregarAlCarrito(Refaccion producto) {
    setState(() {
      _carrito.add(producto);
    });
    // Mensaje rápido (Snack bar)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Agregado: ${producto.nombre}"),
        duration: const Duration(milliseconds: 500),
      ),
    );
  }

  void _limpiarCarrito() {
    setState(() {
      _carrito.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Punto de Venta"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: _limpiarCarrito,
            tooltip: "Cancelar Venta",
          ),
        ],
      ),
      body: Column(
        children: [
          // SECCIÓN 1: Lista de Productos (Arriba)
          Expanded(
            flex: 2, // Ocupa más espacio
            child: ListView.builder(
              itemCount: _catalogo.length,
              itemBuilder: (context, index) {
                final item = _catalogo[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: newMethod(),
                      child: Icon(item.icono, color: Colors.orange),
                    ),
                    title: Text(
                      item.nombre,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("\$${item.precio.toStringAsFixed(2)}"),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.add_circle,
                        color: Colors.green,
                        size: 30,
                      ),
                      onPressed: () => _agregarAlCarrito(item),
                    ),
                  ),
                );
              },
            ),
          ),

          const Divider(height: 1, color: Colors.grey),

          // SECCIÓN 2: Resumen de Venta (Abajo - Estilo Ticket)
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.black45, // Fondo oscuro para resaltar
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Artículos: ${_carrito.length}",
                      style: const TextStyle(fontSize: 16),
                    ),
                    const Text(
                      "TOTAL A PAGAR",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Botón de Ver Detalle (Opcional)
                    TextButton.icon(
                      onPressed: () {
                        // Aquí podrías abrir un diálogo con la lista del carrito
                      },
                      icon: const Icon(Icons.list),
                      label: const Text("Ver lista"),
                    ),
                    // EL GRAN TOTAL
                    Text(
                      "\$${_totalVenta.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.greenAccent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _carrito.isEmpty
                        ? null
                        : () {
                            // AQUÍ IRÍA LA LÓGICA DE GUARDAR O IMPRIMIR
                            // ignore: avoid_print
                            print("Venta realizada por \$$_totalVenta");
                            _limpiarCarrito();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("✅ ¡Venta Registrada con Éxito!"),
                              ),
                            );
                          },
                    icon: const Icon(Icons.print),
                    label: const Text("COBRAR E IMPRIMIR TICKET"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color newMethod() {
    var withOpacity = Colors.orange.withOpacity(0.2);
    return withOpacity;
  }
}
