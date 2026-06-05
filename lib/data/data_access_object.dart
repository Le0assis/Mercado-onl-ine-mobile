import "package:trabalho_final_flutter_3telas/models/item.dart";
import "package:sqflite/sqflite.dart" as sql;
class DataAccessObject {

  static Future<void> criarTabelas(sql.Database database) async {
    await database.execute("""
      CREATE TABLE itens (
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        nome TEXT NOT NULL,
        quantidade INTEGER,
        preco REAL
      );
    """);
  }  

  static Future<sql.Database> db() async {
    return sql.openDatabase(
      "listadecompras.db",  
      version: 3, // 🔄 Aumentamos para a versão 3 para forçar a atualização da tabela
      onCreate: (sql.Database database, int versao) async {
        await criarTabelas(database);
      },
      onUpgrade: (sql.Database database, int versaoAntiga, int versaoNova) async {
        // Se o banco já existia, apaga a versão antiga e cria a nova com a coluna preço
        await database.execute("DROP TABLE IF EXISTS itens");
        await criarTabelas(database);
      }
    );
  }

  // C: Create (Salva o produto com preço no carrinho)
  static Future<int> incluirItem(Item item) async {
    final db = await DataAccessObject.db();
    final valores = {
      "nome": item.nome, 
      "quantidade": item.quantidade, 
      "preco": item.preco
    };
    final idIncluido = await db.insert("itens", valores);
    return idIncluido;
  }

  // R: Read (Consulta tudo que está no carrinho)
  static Future<List<Item>> obterItens() async {
    final db = await DataAccessObject.db();
    final mapas = await db.query("itens", orderBy: "nome"); 
    return mapas.map((map) => Item.fromMap(map)).toList();
  }

  // U: Update (Altera a quantidade ou preço de um item)
  static Future<int> alterarItem(Item item) async {
    final db = await DataAccessObject.db();
    final valores = {
      "nome": item.nome,
      "quantidade": item.quantidade,
      "preco": item.preco
    };
    final resultado = await db.update(
      "itens", valores, where: "id = ?", whereArgs: [item.id]
    );
    return resultado;
  }

  // D: Delete (Remove o item do carrinho)
  static Future<bool> excluirItem(Item item) async {
    final db = await DataAccessObject.db();
    final resultado = await db.delete(
      "itens", where: "id = ?", whereArgs: [item.id]
    );
    return resultado > 0;
  }
}