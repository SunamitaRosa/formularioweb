import 'package:flutter/material.dart'; // Importa o pacote de widgets do Flutter
import 'views/cad_tela_inicial.dart'; // Importa a tela inicial

// Função principal do sistema
void main() {
  // Inicia o app executando o widget MyApp
  runApp(const MyApp());
}

// Classe principal do app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Retorna a estrutura principal do app
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Remove a faixa de debug no canto da tela
      title: 'Cadastro de Clientes', // Define o título do app
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true, // Ativa os recursos visuais do Material 3
      ),
      home: const CadTelaInicial(), // Define que a tela inicial será a primeira tela exibida
    );
  }
}