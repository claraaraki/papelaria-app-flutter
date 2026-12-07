import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'app_exception.dart';

/// Configuração e conexão com o banco SQLite (equivalente ao arquivo de conexão)
class AppDatabase {
  static const _nomeBanco = 'papelaria.db';
  static const _versao = 1;
  static Database? _db;

  static Future<Database> get conexao async {
    if (_db != null && _db!.isOpen) return _db!;
    try {
      final caminho = join(await getDatabasesPath(), _nomeBanco);
      _db = await openDatabase(caminho, version: _versao, onCreate: _criarBanco);
      return _db!;
    } catch (e) {
      throw AppException('Falha na conexão com o banco de dados: $e');
    }
  }

  /// Mesmo conteúdo de database/script.sql
  static Future<void> _criarBanco(Database db, int versao) async {
    await db.execute('''
      CREATE TABLE produto (
        id        INTEGER PRIMARY KEY AUTOINCREMENT,
        nome      TEXT    NOT NULL,
        categoria TEXT    NOT NULL,
        preco     REAL    NOT NULL CHECK (preco >= 0)
      )
    ''');

    const iniciais = [
      ['Caderno universitário 10 matérias', 'Cadernos', 24.90],
      ['Caneta esferográfica azul', 'Escrita', 2.50],
      ['Lápis grafite HB', 'Escrita', 1.80],
      ['Borracha branca', 'Escrita', 1.50],
      ['Papel sulfite A4 (500 folhas)', 'Papéis', 32.00],
      ['Tesoura sem ponta', 'Acessórios', 7.90],
    ];
    final batch = db.batch();
    for (final p in iniciais) {
      batch.rawInsert('INSERT INTO produto (nome, categoria, preco) VALUES (?, ?, ?)', p);
    }
    await batch.commit(noResult: true);
  }
}
