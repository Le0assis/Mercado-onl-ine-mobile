import 'package:flutter/material.dart';
import 'package:trabalho_final_flutter_3telas/data/data_access_object.dart';
import 'package:trabalho_final_flutter_3telas/models/item.dart';
import 'package:trabalho_final_flutter_3telas/models/cartao_produto.dart';
import 'package:trabalho_final_flutter_3telas/screens/lista_de_compras.dart'; // Importa a tela do carrinho

class HomeMercado extends StatefulWidget {
  const HomeMercado({super.key});

  @override
  State<HomeMercado> createState() => _HomeMercadoState();
}

class _HomeMercadoState extends State<HomeMercado> {
  // 🔄 Definimos as frutas da vitrine com seus respectivos preços reais
  final List<Map<String, dynamic>> _vitrineComPrecos = [
    {'nome': 'Laranja', 'preco': 4.50},
    {'nome': 'Maçã', 'preco': 7.90},
    {'nome': 'Banana', 'preco': 5.20},
    {'nome': 'Melancia', 'preco': 12.00},
    {'nome': 'Morango', 'preco': 8.50},
  ];

  final List<String> _banners = [
    'https://images.unsplash.com/photo-1542838132-92c53300491e?w=500',
    'https://images.unsplash.com/photo-1610348725531-843dff563e2c?w=500',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mercado Express 🍎"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart, size: 28),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ListaDeCompras()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CARROSSEL
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Ofertas do Dia 🔥',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 160,
              child: CarouselView(
                itemExtent: MediaQuery.of(context).size.width * 0.8,
                itemSnapping: true,
                children: _banners
                    .map(
                      (url) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: NetworkImage(url),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),

            // VITRINE
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Vitrine de Frutas',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _vitrineComPrecos.length,
              itemBuilder: (context, index) {
                final produto = _vitrineComPrecos[index];
                final String nome = produto['nome'];
                final double preco = produto['preco'];

                return CartaoProduto(
                  nome: nome,
                  preco: preco.toStringAsFixed(
                    2,
                  ),
                  onAdicionar: () async {
                    List<Item> itensNoCarrinho =
                        await DataAccessObject.obterItens();

                    Item? itemExistente;
                    for (var item in itensNoCarrinho) {
                      if (item.nome == nome) {
                        itemExistente = item;
                        break;
                      }
                    }

                    if (itemExistente != null) {
                      itemExistente.quantidade += 1;
                      await DataAccessObject.alterarItem(itemExistente);
                    } else {
                      var novoItem = Item(
                        id: 0,
                        nome: nome,
                        quantidade: 1,
                        preco: preco,
                      );
                      await DataAccessObject.incluirItem(novoItem);
                    }

                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("$nome adicionado(a) ao carrinho! 🛒"),
                        duration: const Duration(milliseconds: 500),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
