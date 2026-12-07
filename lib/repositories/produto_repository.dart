import 'package:sqflite/sqflite.dart';

import '../database/app_database.dart';
import '../database/app_exception.dart';
import '../models/produto.dart';

/// CRUD de produto. Todas as consultas usam parâmetros (?) - binding na SQL.
class ProdutoRepository {
  Future<T> _executar<T>(Future<T> Function(Database db) acao) async {
    try {
      final db = await AppDatabase.conexao;
      return await acao(db);
    } on AppException {
      rethrow;
    } on DatabaseException catch (e) {
      throw AppException('Erro ao executar operação no banco de dados: $e');
    } catch (e) {
      throw AppException('Erro inesperado: $e');
    }
  }

  // Listar todos (equivalente a GET /produto)
  Future<List<Produto>> listar() => _executar((db) async {
        final rows = await db.rawQuery('SELECT id, nome, categoria, preco FROM produto ORDER BY id');
        return rows.map(Produto.fromJson).toList();
      });

  // Buscar por id (equivalente a GET /produto/:id)
  Future<Produto> buscar(int id) => _executar((db) async {
        final rows = await db.rawQuery(
            'SELECT id, nome, categoria, preco FROM produto WHERE id = ?', [id]);
        if (rows.isEmpty) throw AppException('Produto não encontrado');
        return Produto.fromJson(rows.first);
      });

  // Cadastrar (equivalente a POST /produto) - retorna o id gerado
  Future<int> criar(Produto p) => _executar((db) {
        return db.rawInsert(
            'INSERT INTO produto (nome, categoria, preco) VALUES (?, ?, ?)',
            [p.nome, p.categoria, p.preco]);
      });

  // Atualizar (equivalente a PUT /produto/:id)
  Future<void> atualizar(Produto p) => _executar((db) async {
        final linhas = await db.rawUpdate(
            'UPDATE produto SET nome = ?, categoria = ?, preco = ? WHERE id = ?',
            [p.nome, p.categoria, p.preco, p.id]);
        if (linhas == 0) throw AppException('Produto não encontrado');
      });

  // Remover (equivalente a DELETE /produto/:id)
  Future<void> remover(int id) => _executar((db) async {
        final linhas = await db.rawDelete('DELETE FROM produto WHERE id = ?', [id]);
        if (linhas == 0) throw AppException('Produto não encontrado');
      });
}
