import 'package:flutter/material.dart'; // Importa o pacote widgets do Flutter
import '../controllers/cad_formulario_controller.dart'; // Importa o controller responsável por salvar os dados

// Classe responsável por exibir a lista dos clientes na tela
class CadLista extends StatefulWidget {
  const CadLista({super.key});

  @override
  State<CadLista> createState() => _CadListaState();
}

class _CadListaState extends State<CadLista> {
  // Controller responsável por buscar os dados no backend
  final _controller = CadFormularioController();
  // Lista que armazena os clientes recebidos no backend
  List<Map<String, dynamic>> clientes = [];

  @override
  void initState() {
    super.initState();
    carregarClientes(); // Busca os clientes no banco de dados quando se inicia a tela
  }

  // Função assincrona responsável por buscar os clientes via controller e atualizar a tela
  void carregarClientes() async {
    final dados = await _controller.listarClientes();
    setState(() {
      clientes = dados;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lista de Clientes")), // Barra superior
      // Verifica se existem clientes cadastrados
      body: clientes.isEmpty
          // Se não houver clientes...
          ? const Center(child: Text("Nenhum cliente cadastrado"))
          // Se houver clientes...
          : ListView.builder(
              itemCount: clientes.length, // Número de itens da lista
              itemBuilder: (context, index) {
                final cliente = clientes[index]; // Seleciona o cliente atual
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.person), // Ícone do cliente
                    title: Text(cliente["nome"]), // Nome em destaque
                  subtitle: Column( // Informações adicionais
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Email: ${cliente["email"]}"),
                        Text("CPF: ${cliente["cpf"]}"),
                        Text("Cidade: ${cliente["cidade"]} - ${cliente["estado"]}"),
                        Text("Telefone: ${cliente["telefone"]}"),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}