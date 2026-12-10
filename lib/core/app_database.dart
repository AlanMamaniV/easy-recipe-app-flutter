import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Configuración y apertura perezosa (*lazy*) de la base de datos SQLite local.
///
/// Pertenece a la capa transversal `core/` y es inyectada en los DAO de la capa
/// `infrastructure/` mediante `get_it`.
///
/// Actualmente administra la tabla `favorites`, donde se persisten los `id` de
/// las recetas que el usuario marca como favoritas en su dispositivo.
class AppDatabase {
  /// Nombre del archivo SQLite en el almacenamiento local del dispositivo.
  static const String _databaseName = 'easyrecipe_db';

  /// Versión del esquema actual. Increméntala al agregar nuevas tablas o columnas.
  static const int _databaseVersion = 1;

  Database? _database;

  /// Obtiene la instancia abierta de [Database].
  ///
  /// La base de datos se inicializa únicamente la primera vez que se invoca
  /// este getter (*lazy initialization*) y luego se reutiliza.
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  /// Crea o abre el archivo SQLite en la ruta estándar del sistema operativo.
  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final dbPath = join(databasesPath, _databaseName);

    return openDatabase(
      dbPath,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  /// Ejecuta las sentencias DDL la primera vez que se crea la base de datos.
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE favorites (
        id INTEGER PRIMARY KEY
      )
    ''');
  }
}
