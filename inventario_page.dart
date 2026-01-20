import 'package:flutter/material.dart';
import 'catalogo_alessia.dart'; // <--- IMPORTANTE: Importamos el archivo nuevo

// Modelo de tu inventario local (lo que realmente tienes físico)
class Producto {
  String nombre;
  int stock;
  double precioCosto;
  int stockMinimo;

  Producto({
    required this.nombre,
    required this.stock,
    required this.precioCosto,
    this.stockMinimo = 5,
  });
}

class InventarioPage extends StatefulWidget {
  const InventarioPage({super.key});

  @override
  State<InventarioPage> createState() => _InventarioPageState();
}

class _InventarioPageState extends State<InventarioPage> {
  // Tu inventario actual (vacío al inicio o con datos de prueba)
  final List<Producto> _miInventario = [];

  double get _valorTotal => _miInventario.fold(
    0,
    (sum, item) => sum + (item.stock * item.precioCosto),
  );

  // --- LÓGICA DE BÚSQUEDA EN CATÁLOGO ---
  void _abrirCatalogoAlessia() {
    showModalBottomSheet(
      context: context,
      isScrollControlled:
          true, // Para que ocupe toda la pantalla si es necesario
      builder: (context) => const BuscadorAlessia(),
    ).then((productoSeleccionado) {
      // Esta parte se ejecuta cuando regresas del catálogo con un producto
      if (productoSeleccionado != null) {
        _agregarAlInventario(productoSeleccionado as Map<String, dynamic>);
      }
    });
  }

  void _agregarAlInventario(Map<String, dynamic> datos) {
    // Verificamos si ya existe para solo sumar stock
    bool existe = false;
    for (var prod in _miInventario) {
      if (prod.nombre == datos['nombre']) {
        setState(() {
          prod.stock += (datos['cantidad'] as int);
        });
        existe = true;
        break;
      }
    }

    // Si no existe, lo creamos nuevo
    if (!existe) {
      setState(() {
        _miInventario.add(
          Producto(
            nombre: datos['nombre'],
            stock: datos['cantidad'],
            precioCosto: datos['precio'],
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mi Inventario")),

      // Botón principal ahora dice "Importar de Alessia"
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _abrirCatalogoAlessia,
        label: const Text("Cargar Catálogo"),
        icon: const Icon(Icons.download),
        backgroundColor: Colors.blueAccent,
      ),

      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.black87,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Valor Inventario:",
                  style: TextStyle(color: Colors.white),
                ),
                Text(
                  "\$${_valorTotal.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.greenAccent,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _miInventario.isEmpty
                ? const Center(
                    child: Text(
                      "Tu almacén está vacío.\n¡Carga productos del catálogo!",
                      textAlign: TextAlign.center,
                    ),
                  )
                : ListView.builder(
                    itemCount: _miInventario.length,
                    itemBuilder: (context, index) {
                      final item = _miInventario[index];
                      return Card(
                        child: ListTile(
                          leading: CircleAvatar(child: Text("${item.stock}")),
                          title: Text(item.nombre),
                          subtitle: Text("Costo: \$${item.precioCosto}"),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() => _miInventario.removeAt(index));
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// --- WIDGET DEL BUSCADOR (La ventana que se abre) ---
class BuscadorAlessia extends StatefulWidget {
  const BuscadorAlessia({super.key});

  @override
  State<BuscadorAlessia> createState() => _BuscadorAlessiaState();
}

class _BuscadorAlessiaState extends State<BuscadorAlessia> {
  String _busqueda = "";

  @override
  Widget build(BuildContext context) {
    // Filtramos la lista base según lo que escribas
    final listaFiltrada = baseDatosAlessia.where((prod) {
      return prod.nombre.toLowerCase().contains(_busqueda.toLowerCase()) ||
          prod.sku.toLowerCase().contains(_busqueda.toLowerCase());
    }).toList();

    return Container(
      padding: const EdgeInsets.all(20),
      height: MediaQuery.of(context).size.height * 0.8, // 80% de la pantalla
      child: Column(
        children: [
          const Text(
            "Catálogo Alessia",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          TextField(
            decoration: const InputDecoration(
              hintText: "Buscar pieza (ej. Balata, Espejo...)",
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (texto) {
              setState(() => _busqueda = texto);
            },
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: listaFiltrada.length,
              itemBuilder: (context, index) {
                final prod = listaFiltrada[index];
                return ListTile(
                  title: Text(prod.nombre),
                  subtitle: Text(
                    "SKU: ${prod.sku} | Costo Ref: \$${prod.costoPromedio}",
                  ),
                  trailing: const Icon(Icons.add_circle, color: Colors.blue),
                  onTap: () {
                    // Al tocar, pedimos solo la cantidad
                    _pedirCantidad(context, prod);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _pedirCantidad(BuildContext context, ProductoCatalogo prod) {
    final cantidadCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Agregar ${prod.nombre}"),
        content: TextField(
          controller: cantidadCtrl,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: "¿Cuántas piezas tienes?",
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              int cant = int.tryParse(cantidadCtrl.text) ?? 0;
              if (cant > 0) {
                // Devolvemos los datos a la pantalla anterior
                Navigator.pop(ctx); // Cierra diálogo
                Navigator.pop(context, {
                  // Cierra buscador y manda datos
                  'nombre': prod.nombre,
                  'cantidad': cant,
                  'precio': prod.costoPromedio,
                });
              }
            },
            child: const Text("CONFIRMAR"),
          ),
        ],
      ),
    );
  }
}
