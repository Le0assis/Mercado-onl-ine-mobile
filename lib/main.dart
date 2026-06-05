import 'package:trabalho_final_flutter_3telas/screens/home_mercado.dart';
import 'package:flutter/material.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized(); 
  runApp(const MercadoExpressApp());
}

class MercadoExpressApp extends StatelessWidget {
  const MercadoExpressApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      // Começa direto na Home do Mercado
      home: const HomeMercado(), 
    );
  }
}