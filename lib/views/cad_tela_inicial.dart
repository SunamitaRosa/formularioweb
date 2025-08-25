import 'package:flutter/material.dart'; // Importa o pacote de widgets do Flutter
import 'cad_formulario_view.dart'; // Importa a tela que será chamada a partir da tela inicial
import 'cad_lista.dart'; // Importa a tela que será chamada a partir da tela inicial

// Classe da tela inicial, que pode mudar seu estado dinamicamente
class CadTelaInicial extends StatelessWidget {
  const CadTelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Estrutura padrão da tela
      appBar: AppBar(
        title: const Text("Tela Inicial"), // Título exibido no topo da tela inicial
        centerTitle: true, // Centraliza o título no AppBar
      ),
      body: Center( // Centraliza o conteúdo na tela
        child: Column( // Organiza os botões em coluna
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Botão para listar os clientes
            ElevatedButton.icon(
              icon: const Icon(Icons.list, size: 28), // Ícone da lista
              label: const Text(
                "Clientes cadastrados",
                style: TextStyle(fontSize: 20), // Tamanho da fonte
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20), // Espaçamento
                minimumSize: const Size(250, 60), // Tamanho do botão
                textStyle: const TextStyle(fontSize: 20), // Estilo do texto
              ),
              onPressed: () {
                // Navega para o CadLista (lista de clientes)
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CadLista()),
                );
              },
            ),
            const SizedBox(height: 20), // Espaço entre os botões
            ElevatedButton.icon(
              // Botão para cadastrar clientes
              icon: const Icon(Icons.add, size: 28), // Ícone de cadastro
              label: const Text(
                "Cadastrar cliente",
                style: TextStyle(fontSize: 20), // Tamanho da fonte
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20), // Espaçamento
                minimumSize: const Size(250, 60), // Tamanho do botão
                textStyle: const TextStyle(fontSize: 20), // Estilo do texto
              ),
              onPressed: () {
                Navigator.push(
                  // Navega para o CadFormularioView (tela de cadastro dos clientes)
                  context,
                  MaterialPageRoute(builder: (_) => const CadFormularioView()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}