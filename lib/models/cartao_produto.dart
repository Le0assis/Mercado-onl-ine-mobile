import 'package:flutter/material.dart';

class CartaoProduto extends StatelessWidget {
  final String nome;
  final String preco;
  final VoidCallback onAdicionar;

  // Parâmetros obrigatórios no construtor
  const CartaoProduto({
    super.key,
    required this.nome,
    required this.preco,
    required this.onAdicionar,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.orangeAccent,
          child: Icon(Icons.shopping_bag, color: Colors.white),
        ),
        title: Text(
          nome,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          'R\$ $preco',
          style: const TextStyle(color: Colors.green, fontSize: 14),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.add_circle, color: Colors.orange, size: 30),
          onPressed: onAdicionar,
        ),
      ),
    );
  }
}