import 'base_datos.dart';
import 'package:flutter/material.dart';

// ==========================================
// 1. ZONA DE LÓGICA (El Cerebro)
// ==========================================
class CalculadoraTaller {
  static double calcularMetaMensual({
    required double gastosFijos,
    required double precioPorHora,
    required double costoInsumos,
  }) {
    double margen = precioPorHora - costoInsumos;
    if (margen <= 0) return 0;
    return gastosFijos / margen;
  }
}

// ==========================================
// 2. ZONA DE WIDGETS PERSONALIZADOS
// ==========================================
class TarjetaProgreso extends StatelessWidget {
  final double porcentaje;
  final String titulo;
  final String textoInferior;

  const TarjetaProgreso({
    super.key,
    required this.porcentaje,
    required this.titulo,
    required this.textoInferior,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E2329),
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const Icon(
                  Icons.trending_up,
                  color: Colors.greenAccent,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 15),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: porcentaje > 1.0 ? 1.0 : porcentaje,
                minHeight: 12,
                backgroundColor: Colors.grey[800],
                color: const Color(0xFF76FF03),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              textoInferior,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 3. LA APP PRINCIPAL
// ==========================================
void main() => runApp(const MotospeedProApp());

class MotospeedProApp extends StatelessWidget {
  const MotospeedProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Motospeed Pro',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: const ColorScheme.dark(primary: Colors.orange),
        useMaterial3: true,
      ),
      home: const MotospeedDashboard(),
    );
  }
}

// ==========================================
// PANTALLA PRINCIPAL (DASHBOARD) - VERSIÓN ACTIVADA
// ==========================================

class MotospeedDashboard extends StatefulWidget {
  const MotospeedDashboard({super.key});

  @override
  State<MotospeedDashboard> createState() => _MotospeedDashboardState();
}

class _MotospeedDashboardState extends State<MotospeedDashboard> {
  // Datos simulados para la gráfica
  final double metaHoras = 160.0;
  final double horasActuales = 95.5;

  // --- FUNCIÓN 1: MENÚ RÁPIDO (Botón Flotante) ---
  void _mostrarMenuRapido() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1E1E1E),
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              color: Colors.grey,
              margin: const EdgeInsets.only(bottom: 20),
            ),
            const Text(
              "ACCESO RÁPIDO",
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 20),

            // Opción 1: Venta Rápida
            ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.blueGrey,
                child: Icon(Icons.point_of_sale, color: Colors.white),
              ),
              title: const Text(
                "Nueva Venta",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context); // Cerrar menú
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PuntoVentaPage(),
                  ),
                );
              },
            ),

            // Opción 2: Recibir Moto
            ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFF1565C0),
                child: Icon(Icons.motorcycle, color: Colors.white),
              ),
              title: const Text(
                "Ingresar Moto a Taller",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const OrdenesPage()),
                );
              },
            ),

            // Opción 3: Agregar Stock
            ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFD32F2F),
                child: Icon(Icons.add_box, color: Colors.white),
              ),
              title: const Text(
                "Agregar Refacción",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const InventarioPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // --- FUNCIÓN 2: PERFIL DE USUARIO (Botón Ajustes) ---
  void _mostrarPerfil() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage('images/a_dot_burr.jpeg'),
              backgroundColor: Colors.orange,
            ), // Usa tu imagen si carga
            const SizedBox(height: 15),
            const Text(
              "Administrador",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              "Taller Motospeed Pro",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            const Divider(color: Colors.white24),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.orange),
              title: const Text(
                "Configuración",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                "Cerrar Sesión",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Calculamos porcentaje para la barra
    double porcentaje = horasActuales / metaHoras;

    return Scaffold(
      // 1. APPBAR ACTUALIZADA
      appBar: AppBar(
        title: const Text(
          "MOTOSPEED PRO",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        elevation: 0,

        // ¡OJO! Aquí borré el "leading: IconButton..."
        // Flutter pondrá el icono de menú (hamburguesa) automáticamente.
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: _mostrarPerfil,
          ),
        ],
      ),

      // 2. AQUÍ CONECTAMOS EL MENÚ NUEVO
      drawer: const MenuLateral(),

      body: ListView(
        // ... (el resto de tu código sigue igual) ...
        padding: const EdgeInsets.all(16.0),
        children: [
          // Tarjeta de Progreso (La que ya tenías)
          TarjetaProgreso(
            titulo: "Meta Mensual (Punto de Equilibrio)",
            porcentaje: porcentaje,
            textoInferior:
                "${(porcentaje * 100).toStringAsFixed(0)}% Alcanzado este mes",
          ),

          const SizedBox(height: 20),

          // Imagen de Portada
          Container(
            height: 160,
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(15),
              image: const DecorationImage(
                image: AssetImage('images/a_dot_burr.jpeg'),
                fit: BoxFit.cover,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black54,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            // Fallback si no hay imagen
            child: const Center(
              child: Icon(Icons.motorcycle, size: 50, color: Colors.white10),
            ),
          ),

          const SizedBox(height: 25),
          const Text(
            "MÓDULOS DEL TALLER",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          // --- BOTONES PRINCIPALES (Ya conectados) ---
          _buildMenuButton(
            context,
            "PUNTO DE VENTA",
            Icons.point_of_sale,
            Colors.blueGrey.shade700,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PuntoVentaPage()),
              );
            },
          ),

          const SizedBox(height: 15),

          _buildMenuButton(
            context,
            "ÓRDENES DE TRABAJO",
            Icons.assignment,
            const Color(0xFF1565C0),
            () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OrdenesPage()),
              );
            },
          ),

          const SizedBox(height: 15),

          _buildMenuButton(
            context,
            "INVENTARIO Y STOCK",
            Icons.warehouse,
            const Color(0xFFD32F2F),
            () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const InventarioPage()),
              );
            },
          ),

          const SizedBox(height: 15),

          _buildMenuButton(
            context,
            "CALCULADORA COSTOS",
            Icons.calculate,
            Colors.orange.shade800,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CalculadoraRHPage(),
                ),
              );
            },
          ),

          const SizedBox(height: 30), // Espacio extra al final
        ],
      ),

      // 2. BOTÓN FLOTANTE ACTIVADO
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF76FF03), // Verde Neón
        onPressed: _mostrarMenuRapido, // <--- AHORA ABRE EL MENÚ
        child: const Icon(
          Icons.bolt,
          color: Colors.black,
          size: 30,
        ), // Ícono de Rayo (Acción rápida)
      ),
    );
  }

  Widget _buildMenuButton(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    VoidCallback onPress,
  ) {
    return ElevatedButton(
      onPressed: onPress,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
      ),
      child: Row(
        children: [
          Icon(icon, size: 30),
          const SizedBox(width: 20),
          Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white54),
        ],
      ),
    );
  }
}

// ==========================================
// 4. PANTALLA: CALCULADORA RH
// ==========================================
class CalculadoraRHPage extends StatefulWidget {
  const CalculadoraRHPage({super.key});

  @override
  State<CalculadoraRHPage> createState() => _CalculadoraRHPageState();
}

class _CalculadoraRHPageState extends State<CalculadoraRHPage> {
  final _sueldoController = TextEditingController();
  final _gastosController = TextEditingController();
  final _horasController = TextEditingController();
  double _costoHora = 0.0;
  double _puntoEquilibrio = 0.0;
  final double _precioVentaPromedio = 450.0;

  void _calcular() {
    setState(() {
      double sueldo = double.tryParse(_sueldoController.text) ?? 0;
      double gastos = double.tryParse(_gastosController.text) ?? 0;
      double horas = double.tryParse(_horasController.text) ?? 1;
      double totalGastosFijos = sueldo + gastos;
      _costoHora = totalGastosFijos / horas;
      _puntoEquilibrio = totalGastosFijos / _precioVentaPromedio;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculadora Administrativa")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              "Ingresa tus gastos mensuales:",
              style: TextStyle(fontSize: 18, color: Colors.orange),
            ),
            const SizedBox(height: 20),
            _campoTexto(
              _sueldoController,
              "Tu Sueldo Deseado",
              Icons.person_outline,
            ),
            const SizedBox(height: 15),
            _campoTexto(
              _gastosController,
              "Renta, Luz, Agua, Internet",
              Icons.home_work_outlined,
            ),
            const SizedBox(height: 15),
            _campoTexto(
              _horasController,
              "Horas laborables al mes",
              Icons.access_time,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _calcular,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                "CALCULAR REALIDAD",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 30),
            if (_costoHora > 0) ...[
              const Divider(color: Colors.white24),
              _filaResultado(
                "Costo real por hora:",
                "\$${_costoHora.toStringAsFixed(2)}",
              ),
              const SizedBox(height: 10),
              _filaResultado(
                "Punto Equilibrio (Hrs):",
                "${_puntoEquilibrio.toStringAsFixed(1)} hrs",
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _campoTexto(
    TextEditingController controller,
    String label,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.orange),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: Colors.grey[900],
      ),
    );
  }

  Widget _filaResultado(String titulo, String valor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(titulo, style: const TextStyle(fontSize: 16)),
        Text(
          valor,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.greenAccent,
          ),
        ),
      ],
    );
  }
}

// ==========================================
// 5. PANTALLA: PUNTO DE VENTA (Con Buscador)
// ==========================================
class PuntoVentaPage extends StatefulWidget {
  const PuntoVentaPage({super.key});

  @override
  State<PuntoVentaPage> createState() => _PuntoVentaPageState();
}

class _PuntoVentaPageState extends State<PuntoVentaPage> {
  // 1. EL CATÁLOGO MAESTRO (Todos los productos siempre)
  final List<Map<String, dynamic>> _catalogoMaestro = [
    {'nombre': 'Aceite Motul 4T', 'precio': 220.0, 'icono': Icons.opacity},
    {'nombre': 'Bujía NGK', 'precio': 85.0, 'icono': Icons.flash_on},
    {'nombre': 'Filtro de Aire', 'precio': 150.0, 'icono': Icons.air},
    {'nombre': 'Balatas Del.', 'precio': 120.0, 'icono': Icons.disc_full},
    {'nombre': 'Ajuste Cadena', 'precio': 50.0, 'icono': Icons.link},
    {
      'nombre': 'Mano de Obra (Hr)',
      'precio': 450.0,
      'icono': Icons.engineering,
    },
    {'nombre': 'Lavado Moto', 'precio': 80.0, 'icono': Icons.cleaning_services},
    {'nombre': 'Parche Llanta', 'precio': 100.0, 'icono': Icons.tire_repair},
    {
      'nombre': 'Espejos (Par)',
      'precio': 120.0,
      'icono': Icons.remove_red_eye,
    }, // Agregué un par más para probar
    {'nombre': 'Foco LED', 'precio': 180.0, 'icono': Icons.lightbulb},
  ];

  // 2. LISTA FILTRADA (Esta es la que se ve en pantalla)
  List<Map<String, dynamic>> _catalogoVisible = [];

  final List<Map<String, dynamic>> _carrito = [];
  double _totalVenta = 0.0;

  // Controlador del buscador
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Al iniciar, la lista visible es igual a la maestra (muestra todo)
    _catalogoVisible = _catalogoMaestro;
  }

  // --- LÓGICA DE BÚSQUEDA ---
  void _filtrarProductos(String query) {
    setState(() {
      if (query.isEmpty) {
        // Si borran el texto, mostramos todo de nuevo
        _catalogoVisible = _catalogoMaestro;
      } else {
        // Filtramos buscando coincidencias (sin importar mayúsculas/minúsculas)
        _catalogoVisible = _catalogoMaestro
            .where(
              (producto) => producto['nombre'].toLowerCase().contains(
                query.toLowerCase(),
              ),
            )
            .toList();
      }
    });
  }

  // --- FUNCIONES DEL CARRITO ---
  void _agregarProducto(Map<String, dynamic> producto) {
    setState(() {
      _carrito.add(producto);
      _totalVenta += producto['precio'];
    });
    // Opcional: Limpiar búsqueda al agregar
    // _searchController.clear();
    // _filtrarProductos('');
  }

  void _limpiarCarrito() {
    setState(() {
      _carrito.clear();
      _totalVenta = 0.0;
    });
  }

  void _cobrar() {
    if (_carrito.isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '¡Venta de \$${_totalVenta.toStringAsFixed(2)} guardada!',
        ),
        backgroundColor: Colors.green,
      ),
    );
    _limpiarCarrito();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Caja Registradora"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: _limpiarCarrito,
          ),
        ],
      ),
      body: Column(
        children: [
          // --- BARRA DE BÚSQUEDA ---
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              onChanged:
                  _filtrarProductos, // Cada letra que escribas activa el filtro
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Buscar producto...",
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.orange),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          _searchController.clear();
                          _filtrarProductos('');
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.grey[900],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // --- GRILLA DE PRODUCTOS ---
          Expanded(
            flex: 6,
            child: Container(
              color: Colors.black12,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: _catalogoVisible.isEmpty
                  ? const Center(
                      child: Text(
                        "No se encontraron productos",
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 1.5,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),
                      itemCount:
                          _catalogoVisible.length, // Usamos la lista visible
                      itemBuilder: (context, index) {
                        final prod = _catalogoVisible[index];
                        return GestureDetector(
                          onTap: () => _agregarProducto(prod),
                          child: Card(
                            color: Colors.blueGrey.shade900,
                            elevation: 4,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  prod['icono'],
                                  size: 30,
                                  color: Colors.orange,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  prod['nombre'],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                Text(
                                  "\$${prod['precio']}",
                                  style: const TextStyle(
                                    color: Colors.greenAccent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),

          // --- TICKET DE VENTA (Igual que antes) ---
          Expanded(
            flex: 4,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFF1E1E1E),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  const Text(
                    "TICKET DE VENTA",
                    style: TextStyle(color: Colors.grey, letterSpacing: 2),
                  ),
                  const Divider(color: Colors.white24),
                  Expanded(
                    child: _carrito.isEmpty
                        ? const Center(
                            child: Text(
                              "Selecciona productos arriba",
                              style: TextStyle(color: Colors.white30),
                            ),
                          )
                        : ListView.builder(
                            itemCount: _carrito.length,
                            itemBuilder: (context, index) {
                              final item = _carrito[index];
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    item['nombre'],
                                    style: const TextStyle(
                                      color: Colors.white70,
                                    ),
                                  ),
                                  Text(
                                    "\$${item['precio']}",
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ],
                              );
                            },
                          ),
                  ),
                  const Divider(color: Colors.white),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "TOTAL:",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "\$${_totalVenta.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 28,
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
                      onPressed: _carrito.isEmpty ? null : _cobrar,
                      icon: const Icon(Icons.check_circle),
                      label: const Text("COBRAR"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 6. PANTALLA: ÓRDENES DE TRABAJO
// ==========================================
class OrdenesPage extends StatefulWidget {
  const OrdenesPage({super.key});

  @override
  State<OrdenesPage> createState() => _OrdenesPageState();
}

class _OrdenesPageState extends State<OrdenesPage> {
  final List<Map<String, dynamic>> _ordenes = [
    {
      'cliente': 'Juan Pérez',
      'moto': 'Yamaha FZ 2.0',
      'trabajo': 'Cambio de Aceite y Filtro',
      'estado': 'En Proceso',
      'color': Colors.orange,
      'fecha': 'Hoy 10:00 AM',
    },
    {
      'cliente': 'Ana López',
      'moto': 'Italika WS150',
      'trabajo': 'Ajuste de Carburador',
      'estado': 'Pendiente',
      'color': Colors.red,
      'fecha': 'Ayer 4:30 PM',
    },
  ];

  final _clienteController = TextEditingController();
  final _motoController = TextEditingController();
  final _trabajoController = TextEditingController();

  void _agregarNuevaOrden() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text(
            "Nueva Orden",
            style: TextStyle(color: Colors.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _inputDecorado(_clienteController, "Cliente", Icons.person),
              const SizedBox(height: 10),
              _inputDecorado(_motoController, "Moto", Icons.motorcycle),
              const SizedBox(height: 10),
              _inputDecorado(_trabajoController, "Falla", Icons.build),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                if (_clienteController.text.isNotEmpty) {
                  setState(() {
                    _ordenes.insert(0, {
                      'cliente': _clienteController.text,
                      'moto': _motoController.text,
                      'trabajo': _trabajoController.text,
                      'estado': 'Pendiente',
                      'color': Colors.red,
                      'fecha': 'Ahora',
                    });
                  });
                  _clienteController.clear();
                  _motoController.clear();
                  _trabajoController.clear();
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: const Text("CREAR", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  Widget _inputDecorado(
    TextEditingController controller,
    String label,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.orange),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Taller - Órdenes"),
        backgroundColor: Colors.black,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _agregarNuevaOrden,
        backgroundColor: Colors.orange,
        icon: const Icon(Icons.add, color: Colors.black),
        label: const Text(
          "NUEVA ORDEN",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: _ordenes.length,
        itemBuilder: (context, index) {
          final orden = _ordenes[index];
          return Dismissible(
            key: Key(orden['cliente'] + index.toString()),
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              child: const Icon(Icons.delete, size: 40),
            ),
            onDismissed: (direction) {
              setState(() {
                _ordenes.removeAt(index);
              });
            },
            // ===============================================
            // AQUÍ ESTABA EL ERROR: YA ESTÁ CORREGIDO
            // ===============================================
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetalleOrdenPage(ordenData: orden),
                  ),
                );
              },
              child: Card(
                color: Colors.grey[900],
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: orden['color'], width: 2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            orden['moto'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            orden['estado'],
                            style: TextStyle(
                              color: orden['color'],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Cliente: ${orden['cliente']}",
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        orden['trabajo'],
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==========================================
// 7. PANTALLA: INVENTARIO (CONECTADA A BASE DE DATOS)
// ==========================================
class InventarioPage extends StatefulWidget {
  const InventarioPage({super.key});

  @override
  State<InventarioPage> createState() => _InventarioPageState();
}

class _InventarioPageState extends State<InventarioPage> {
  // Ya no usamos datos fijos, ahora la lista empieza vacía y se llena sola
  List<Map<String, dynamic>> _productos = [];
  bool _cargando = true; // Para mostrar un circulito mientras carga

  final _nombreController = TextEditingController();
  final _precioController = TextEditingController();
  final _stockController = TextEditingController();

  // AL INICIAR LA PANTALLA, CARGAMOS LOS DATOS
  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  // Función para pedirle los datos a la DB
  void _cargarDatos() async {
    final lista = await DB.obtenerInventario();
    setState(() {
      _productos = lista;
      _cargando = false;
    });
  }

  double get _valorTotalInventario {
    double total = 0;
    for (var item in _productos) {
      total += (item['stock'] * item['precio']);
    }
    return total;
  }

  // Función para modificar stock en la BD
  void _modificarStock(int id, int stockActual, int cambio) async {
    int nuevoStock = stockActual + cambio;
    if (nuevoStock >= 0) {
      // Mandamos actualizar a la base de datos
      await DB.actualizarProducto(id, {'stock': nuevoStock});
      // Recargamos la lista visual
      _cargarDatos();
    }
  }

  void _agregarProducto() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text(
          "Nuevo Producto",
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Aquí podrías poner el buscador de Alessia si quieres (código anterior)
            _campoTexto(_nombreController, "Nombre", Icons.settings),
            const SizedBox(height: 10),
            _campoTexto(
              _stockController,
              "Cantidad",
              Icons.numbers,
              esNumero: true,
            ),
            const SizedBox(height: 10),
            _campoTexto(
              _precioController,
              "Precio",
              Icons.attach_money,
              esNumero: true,
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () async {
              if (_nombreController.text.isNotEmpty) {
                // GUARDAR EN BASE DE DATOS
                await DB.insertarProducto({
                  'nombre': _nombreController.text,
                  'stock': int.tryParse(_stockController.text) ?? 0,
                  'precio': double.tryParse(_precioController.text) ?? 0.0,
                  'minimo': 5,
                });

                // Limpiar
                _nombreController.clear();
                _stockController.clear();
                _precioController.clear();
                Navigator.pop(context);

                // Recargar lista para ver el cambio
                _cargarDatos();
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            child: const Text("GUARDAR", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // Función para eliminar (deslizando o botón)
  void _borrarProducto(int id) async {
    await DB.eliminarProducto(id);
    _cargarDatos();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Producto eliminado")));
  }

  Widget _campoTexto(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool esNumero = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: esNumero ? TextInputType.number : TextInputType.text,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.orange),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Almacén (DB)"),
            Text(
              "Valor Total: \$${_valorTotalInventario.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 12, color: Colors.greenAccent),
            ),
          ],
        ),
        backgroundColor: Colors.black,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _agregarProducto,
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add_box, color: Colors.black),
      ),

      body: _cargando
          ? const Center(
              child: CircularProgressIndicator(color: Colors.orange),
            ) // Cargando...
          : _productos.isEmpty
          ? const Center(
              child: Text(
                "Inventario Vacío.\nAgrega tu primer producto.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _productos.length,
              itemBuilder: (context, index) {
                final prod = _productos[index];
                final id = prod['id']; // El ID único de la base de datos
                bool esStockBajo = prod['stock'] <= prod['minimo'];

                return Dismissible(
                  key: Key(id.toString()),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (direction) => _borrarProducto(id),
                  child: Card(
                    color: const Color(0xFF1E1E1E),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        color: esStockBajo ? Colors.red : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 15,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            esStockBajo ? Icons.warning : Icons.inventory_2,
                            color: esStockBajo ? Colors.red : Colors.white70,
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  prod['nombre'],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "\$${prod['precio']}",
                                  style: const TextStyle(
                                    color: Colors.greenAccent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.remove,
                              color: Colors.orange,
                            ),
                            onPressed: () =>
                                _modificarStock(id, prod['stock'], -1),
                          ),
                          Text(
                            "${prod['stock']}",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: esStockBajo ? Colors.red : Colors.white,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add, color: Colors.orange),
                            onPressed: () =>
                                _modificarStock(id, prod['stock'], 1),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

// ==========================================
// 8. PANTALLA: DETALLE ORDEN (Tabs)
// ==========================================
class DetalleOrdenPage extends StatefulWidget {
  final Map<String, dynamic> ordenData;
  const DetalleOrdenPage({super.key, required this.ordenData});
  @override
  State<DetalleOrdenPage> createState() => _DetalleOrdenPageState();
}

class _DetalleOrdenPageState extends State<DetalleOrdenPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _diagnosticoController = TextEditingController();
  final List<Map<String, dynamic>> _repuestosUsados = [];
  final Map<String, bool> _checklist = {
    'Presión de Llantas': false,
    'Tensión de Cadena': false,
    'Luces': false,
    'Aceite': false,
    'Frenos': false,
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _diagnosticoController.text = widget.ordenData['trabajo'] ?? '';
  }

  void _agregarRepuesto() {
    final inventarioDisponible = [
      {'nombre': 'Aceite Motul', 'precio': 220.0},
      {'nombre': 'Bujía NGK', 'precio': 85.0},
      {'nombre': 'Balatas', 'precio': 120.0},
    ];
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) {
        return ListView.builder(
          itemCount: inventarioDisponible.length,
          itemBuilder: (context, index) {
            final item = inventarioDisponible[index];
            return ListTile(
              title: Text(
                item['nombre'].toString(),
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                "\$${item['precio']}",
                style: const TextStyle(color: Colors.orange),
              ),
              onTap: () {
                setState(() {
                  _repuestosUsados.add(item);
                });
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }

  double get _totalRepuestos =>
      _repuestosUsados.fold(0, (sum, item) => sum + item['precio']);

  void _finalizarYEntregar() {
    bool todoCheck = !_checklist.containsValue(false);
    if (!todoCheck) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ ¡Falta completar el Checklist!'),
          backgroundColor: Colors.orange,
        ),
      );
      _tabController.animateTo(2);
      return;
    }
    double manoDeObra = 450.0;
    double totalPagar = manoDeObra + _totalRepuestos;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.black,
        title: const Text(
          "Resumen de Entrega",
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Cliente: ${widget.ordenData['cliente']}",
              style: const TextStyle(color: Colors.grey),
            ),
            Text(
              "TOTAL: \$${totalPagar.toStringAsFixed(2)}",
              style: const TextStyle(
                color: Colors.greenAccent,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('✅ Orden Cobrada.')));
            },
            child: const Text("COBRAR", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.ordenData['moto']),
        backgroundColor: Colors.black,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.orange,
          labelColor: Colors.orange,
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(icon: Icon(Icons.analytics), text: "Diagnóstico"),
            Tab(icon: Icon(Icons.build_circle), text: "Repuestos"),
            Tab(icon: Icon(Icons.fact_check), text: "Calidad"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  "Diagnóstico Técnico:",
                  style: TextStyle(color: Colors.orange),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _diagnosticoController,
                  maxLines: 10,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[900],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: _repuestosUsados.length,
                  itemBuilder: (context, index) {
                    final item = _repuestosUsados[index];
                    return ListTile(
                      title: Text(
                        item['nombre'],
                        style: const TextStyle(color: Colors.white),
                      ),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.remove_circle,
                          color: Colors.red,
                        ),
                        onPressed: () =>
                            setState(() => _repuestosUsados.removeAt(index)),
                      ),
                    );
                  },
                ),
              ),
              ElevatedButton(
                onPressed: _agregarRepuesto,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: const Text(
                  "AGREGAR PIEZA",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
          ListView(
            padding: const EdgeInsets.all(20),
            children: [
              ..._checklist.keys.map((key) {
                return CheckboxListTile(
                  title: Text(key, style: const TextStyle(color: Colors.white)),
                  value: _checklist[key],
                  activeColor: Colors.green,
                  checkColor: Colors.white,
                  onChanged: (val) => setState(() => _checklist[key] = val!),
                );
              }),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _finalizarYEntregar,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text(
                  "FINALIZAR",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// catalogo_alessia.dart

class ProductoCatalogo {
  final String sku; // El código de barras o número de parte
  final String nombre;
  final double costoPromedio;

  const ProductoCatalogo({
    required this.sku,
    required this.nombre,
    required this.costoPromedio,
  });
}

// ESTA ES TU BASE DE DATOS "PRECARGADA"
// En el futuro, esto podría venir de un Excel o una API real.
const List<ProductoCatalogo> baseDatosAlessia = [
  ProductoCatalogo(sku: '001', nombre: 'Aceite Motul 4T', costoPromedio: 180.0),
];

// ==========================================
// WIDGET: MENÚ LATERAL (DRAWER)
// ==========================================

class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      // El fondo del menú
      backgroundColor: const Color(0xFF1E1E1E),
      child: ListView(
        padding: EdgeInsets.zero, // Para que cubra la barra de notificaciones
        children: [
          // 1. CABECERA DEL MENÚ (Perfil)
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: Colors.black,
              image: DecorationImage(
                image: AssetImage(
                  'images/a_dot_burr.jpeg',
                ), // Fondo decorativo (opcional)
                fit: BoxFit.cover,
                opacity: 0.4, // Oscurecer un poco la imagen de fondo
              ),
            ),
            accountName: Text(
              "Administrador",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            accountEmail: Text(
              "taller@motospeed.pro",
              style: TextStyle(color: Colors.orangeAccent),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.orange,
              child: Icon(Icons.person, size: 40, color: Colors.black),
              // Si tienes foto de perfil real, usa esto:
              // backgroundImage: AssetImage('images/tu_foto.jpg'),
            ),
          ),

          // 2. OPCIONES DE NAVEGACIÓN
          _opcionMenu(
            context,
            titulo: "Inicio / Dashboard",
            icono: Icons.dashboard,
            accion: () {
              Navigator.pop(context); // Cierra el menú pero se queda aquí
            },
          ),

          _opcionMenu(
            context,
            titulo: "Punto de Venta",
            icono: Icons.point_of_sale,
            accion: () {
              Navigator.pop(context); // Cierra el menú primero
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PuntoVentaPage()),
              );
            },
          ),

          _opcionMenu(
            context,
            titulo: "Órdenes de Trabajo",
            icono: Icons.assignment,
            accion: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OrdenesPage()),
              );
            },
          ),

          _opcionMenu(
            context,
            titulo: "Inventario & Stock",
            icono: Icons.warehouse,
            accion: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const InventarioPage()),
              );
            },
          ),

          _opcionMenu(
            context,
            titulo: "Calculadora Costos",
            icono: Icons.calculate,
            accion: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CalculadoraRHPage(),
                ),
              );
            },
          ),

          const Divider(color: Colors.grey), // Línea divisoria
          // 3. SECCIÓN ADMINISTRATIVA
          const Padding(
            padding: EdgeInsets.only(left: 20, top: 10, bottom: 10),
            child: Text(
              "CONFIGURACIÓN",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          _opcionMenu(
            context,
            titulo: "Perfil de Usuario",
            icono: Icons.person_outline,
            accion: () {
              Navigator.pop(context);
              // Aquí podrías abrir una página de perfil
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Perfil de Usuario")),
              );
            },
          ),

          _opcionMenu(
            context,
            titulo: "Cerrar Sesión",
            icono: Icons.logout,
            colorIcono: Colors.red,
            colorTexto: Colors.redAccent,
            accion: () {
              Navigator.pop(context);
              // Aquí iría la lógica de logout
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Cerrando sesión...")),
              );
            },
          ),
        ],
      ),
    );
  }

  // Helper para crear botones de menú idénticos
  Widget _opcionMenu(
    BuildContext context, {
    required String titulo,
    required IconData icono,
    required VoidCallback accion,
    Color colorIcono = Colors.orange,
    Color colorTexto = Colors.white,
  }) {
    return ListTile(
      leading: Icon(icono, color: colorIcono),
      title: Text(titulo, style: TextStyle(color: colorTexto)),
      onTap: accion,
    );
  }
}
