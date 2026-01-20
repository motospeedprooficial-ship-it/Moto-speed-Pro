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
  ProductoCatalogo(
    sku: "ALE-001",
    nombre: "Balatas Delanteras Italika FT150",
    costoPromedio: 45.0,
  ),
  ProductoCatalogo(
    sku: "ALE-002",
    nombre: "Balatas Traseras Freno Tambor",
    costoPromedio: 55.0,
  ),
  ProductoCatalogo(
    sku: "ALE-003",
    nombre: "Chicote de Clutch Universal",
    costoPromedio: 35.0,
  ),
  ProductoCatalogo(
    sku: "ALE-004",
    nombre: "Espejos Retrovisores (Par)",
    costoPromedio: 120.0,
  ),
  ProductoCatalogo(
    sku: "ALE-005",
    nombre: "Kit de Arrastre DM200",
    costoPromedio: 450.0,
  ),
  ProductoCatalogo(
    sku: "ALE-006",
    nombre: "Foco Faro Principal LED",
    costoPromedio: 180.0,
  ),
  ProductoCatalogo(
    sku: "ALE-007",
    nombre: "Puños Deportivos Aluminio",
    costoPromedio: 95.0,
  ),
  ProductoCatalogo(
    sku: "ALE-008",
    nombre: "Batería YTX7A-BS Gel",
    costoPromedio: 550.0,
  ),
  ProductoCatalogo(
    sku: "ALE-009",
    nombre: "Carburador PZ30",
    costoPromedio: 600.0,
  ),
  ProductoCatalogo(
    sku: "ALE-010",
    nombre: "Cámara 2.75-18",
    costoPromedio: 85.0,
  ),
];

// Función para buscar un producto por su SKU
ProductoCatalogo? buscarProductoPorSKU(String sku) {
  try {
    return baseDatosAlessia.firstWhere((producto) => producto.sku == sku);
  } catch (e) {
    return null; // Retorna null si no se encuentra el producto
  }
}

// Función para listar todos los productos
List<ProductoCatalogo> listarTodosLosProductos() {
  return baseDatosAlessia;
}

// Función para filtrar productos por un rango de costo
List<ProductoCatalogo> filtrarProductosPorRangoDeCosto(double min, double max) {
  return baseDatosAlessia
      .where(
        (producto) =>
            producto.costoPromedio >= min && producto.costoPromedio <= max,
      )
      .toList();
}
