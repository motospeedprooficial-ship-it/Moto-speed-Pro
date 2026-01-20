import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DB {
  static Database? _database;

  // Si la base de datos ya existe, la usa. Si no, la inicia.
  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('motospeed.db');
    return _database!;
  }

  // Configuración inicial (Crear el archivo en el celular)
  static Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _crearTablas);
  }

  // AQUÍ SE CREAN LAS TABLAS (HOJAS DE CÁLCULO)
  static Future _crearTablas(Database db, int version) async {
    // Tabla Inventario
    await db.execute('''
      CREATE TABLE inventario (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT,
        stock INTEGER,
        precio REAL,
        minimo INTEGER
      )
    ''');

    // Aquí agregaremos más tablas luego (Clientes, Ventas, etc.)
  }

  // --- FUNCIONES PARA EL INVENTARIO ---

  // 1. CREAR (Insertar producto)
  static Future<int> insertarProducto(Map<String, dynamic> producto) async {
    final db = await database;
    return await db.insert('inventario', producto);
  }

  // 2. LEER (Obtener toda la lista)
  static Future<List<Map<String, dynamic>>> obtenerInventario() async {
    final db = await database;
    return await db.query(
      'inventario',
      orderBy: "nombre ASC",
    ); // Ordenado alfabéticamente
  }

  // 3. ACTUALIZAR (Modificar stock)
  static Future<int> actualizarProducto(
    int id,
    Map<String, dynamic> datos,
  ) async {
    final db = await database;
    return await db.update(
      'inventario',
      datos,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // 4. BORRAR
  static Future<int> eliminarProducto(int id) async {
    final db = await database;
    return await db.delete('inventario', where: 'id = ?', whereArgs: [id]);
  }
}
