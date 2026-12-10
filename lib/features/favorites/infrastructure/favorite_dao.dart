import 'package:sqflite/sqflite.dart';

import '../../../core/app_database.dart';

/// Objeto de acceso a datos (DAO) para la tabla `favorites` en SQLite.
///
/// Pertenece a la capa `infrastructure` de la feature `favorites` y encapsula
/// todas las consultas SQL contra [AppDatabase].
class FavoriteDao {
  /// Recibe la instancia compartida de [AppDatabase].
  const FavoriteDao(this._appDatabase);

  final AppDatabase _appDatabase;

  static const String _tableName = 'favorites';

  /// Retorna todos los IDs guardados en la tabla `favorites`.
  Future<List<int>> getFavorites() async {
    final db = await _appDatabase.database;
    final rows = await db.query(_tableName);
    return rows.map((row) => row['id'] as int).toList();
  }

  /// Inserta el [id] de una receta en la tabla `favorites`.
  ///
  /// Usa [ConflictAlgorithm.replace] para evitar errores si el ID ya existe.
  Future<void> addFavorite(int id) async {
    final db = await _appDatabase.database;
    await db.insert(
      _tableName,
      {'id': id},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Elimina de la tabla `favorites` el registro que coincide con [id].
  Future<void> removeFavorite(int id) async {
    final db = await _appDatabase.database;
    await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
