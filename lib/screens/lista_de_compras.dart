import 'package:flutter/material.dart';
import 'package:trabalho_final_flutter_3telas/data/data_access_object.dart';
import 'package:trabalho_final_flutter_3telas/screens/cadastro_cep.dart';
import '../models/item.dart';
class ListaDeCompras extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _ListaDeComprasState();
  }
}

class _ListaDeComprasState extends State<ListaDeCompras> {
  List<Item> _itens = [];

  // Função para buscar os dados e atualizar a tela
  void _atualizarLista() async {
    final dados = await DataAccessObject.obterItens();
    setState(() {
      _itens = dados;
    });
  }

  @override
  void initState() {
    super.initState();
    _atualizarLista();
  }

  void _excluirItem(Item item) async {
    await DataAccessObject.excluirItem(item);
    _atualizarLista();
  }

  double _calcularTotalGeral() {
    double total = 0.0;
    for (var item in _itens) {
      total += item.preco * item.quantidade;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    double totalGeral = _calcularTotalGeral();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Meu Carrinho 🛒"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: _itens.isEmpty
          ? const Center(
              child: Text("Seu carrinho está vazio.\nAdicione produtos na vitrine!", 
              textAlign: TextAlign.center, 
              style: TextStyle(fontSize: 16, color: Colors.grey)),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: _itens.length,
                    itemBuilder: (context, index) {
                      final item = _itens[index];
                      double subtotalItem = item.preco * item.quantidade;

                      return ListTile(

                        leading: const Icon(Icons.shopping_bag_outlined, color: Colors.orange),
                        title: Text(item.nome, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text("Qtd: ${item.quantidade} x R\$ ${item.preco.toStringAsFixed(2)}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "R\$ ${subtotalItem.toStringAsFixed(2)}",
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 15),
                            ),
                            IconButton(
                              onPressed: () => _excluirItem(item), 
                              icon: const Icon(Icons.delete, color: Colors.red, size: 22)
                            ),
                          ],
                        ),
                      );
                    }
                  ),
                ),
                
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    border: Border(top: BorderSide(color: Colors.grey[300]!)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Total do Pedido:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text(
                            "R\$ ${totalGeral.toStringAsFixed(2)}", 
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green)
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: FilledButton(
                          onPressed: () {
                            String resumoPedido = _itens.map((e) => "${e.quantidade}x ${e.nome}").join(", ");
                            String textoFinal = "$resumoPedido (Total: R\$ ${totalGeral.toStringAsFixed(2)})";

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CadastroCep(produtoComprado: textoFinal),
                              ),
                            );
                          },
                          style: FilledButton.styleFrom(backgroundColor: Colors.orange),
                          child: const Text("Avançar para Entrega ➔", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            )
    );
  }
}