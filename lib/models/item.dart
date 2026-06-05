class Item {
  int id = 0;
  String nome;
  int quantidade;
  double preco;

  Item({ 
    required this.id, 
    required this.nome, 
    required this.quantidade, 
    required this.preco
  });

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      id: map["id"],
      nome: map["nome"], 
      quantidade: map["quantidade"],
      preco: (map["preco"] as num).toDouble()
    );
  }
}