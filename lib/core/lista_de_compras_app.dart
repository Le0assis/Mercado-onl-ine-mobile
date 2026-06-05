import 'package:flutter/material.dart';
import 'package:trabalho_final_flutter_3telas/screens/lista_de_compras.dart';

class ListaDeComprasApp extends StatelessWidget {
  const ListaDeComprasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.green)),
      home: ListaDeCompras(),
    );
  }
}