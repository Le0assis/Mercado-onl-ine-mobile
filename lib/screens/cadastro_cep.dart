import 'package:trabalho_final_flutter_3telas/core/api_services.dart';
import 'package:trabalho_final_flutter_3telas/core/via_cep_model.dart';
import 'package:flutter/material.dart';
import 'package:trabalho_final_flutter_3telas/screens/tela_confirmacao.dart';

class CadastroCep extends StatefulWidget {
  final String produtoComprado;

  const CadastroCep({super.key, required this.produtoComprado});

  @override
  State<StatefulWidget> createState() => _CadastroCep();
}

class _CadastroCep extends State<CadastroCep> {
  final _cepController = TextEditingController();
  final _logradouroController = TextEditingController();
  final _bairroController = TextEditingController();
  final _cidadeController = TextEditingController();
  final _estadoController = TextEditingController();

  var _carregando = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Finalizar Entrega"),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange),
                ),
                child: Text(
                  "Você está finalizando o pedido de: ${widget.produtoComprado} 🛒",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Row(
                children: [
                  SizedBox(
                    width:
                        200, 
                    child: TextField(
                      controller: _cepController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text("CEP"),
                        hintText: "Digite o CEP",
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () async {
                      setState(() {
                        _carregando = true;
                      });
                      ViaCepModel? dados = await ApiServices.getCEP(
                        cep: _cepController.text,
                      );
                      if (dados == null) {
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("CEP inválido")),
                        );
                        setState(() {
                          _carregando = false;
                        });
                      } else {
                        setState(() {
                          _logradouroController.text = dados.logradouro;
                          _bairroController.text = dados.bairro;
                          _cidadeController.text = dados.localidade;
                          _estadoController.text = dados.estado;
                          _carregando = false;
                        });
                      }
                    },
                    child: _carregando
                        ? const SizedBox(
                            width: 15,
                            height: 15,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text("Buscar"),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _logradouroController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Logradouro",
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _bairroController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Bairro",
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _cidadeController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Cidade",
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _estadoController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Estado",
                ),
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: () {
                    // 🔄 Lógica de navegação para a tela final de OK
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TelaConfirmacao(),
                      ),
                    );
                  },
                  style: FilledButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text(
                    "Confirmar Pedido",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
