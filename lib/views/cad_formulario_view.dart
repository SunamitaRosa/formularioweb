import 'package:flutter/material.dart'; // Importa o pacote de widgets do Flutter
import '../controllers/cad_formulario_controller.dart'; // Importa o controller responsável por salvar os dados do cliente

// Classe que define que a tela pode mudar seu estado dinamicamente
class CadFormularioView extends StatefulWidget {
  const CadFormularioView({super.key});

  @override
  State<CadFormularioView> createState() => _CadFormularioViewState();
}

// Classe que verifica o estado da tela de cadastro
class _CadFormularioViewState extends State<CadFormularioView> {
  final _formKey = GlobalKey<FormState>(); // Chave para validar o formulário
  final _controller = CadFormularioController(); // Instância que contém a lógica de salvar os dados

  // Controladores que capturam o texto digitado em cada campo
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController cpfController = TextEditingController();
  final TextEditingController cidadeController = TextEditingController();
  final TextEditingController estadoController = TextEditingController();
  final TextEditingController telefoneController = TextEditingController();

  // Função que salva os dados do cliente no banco de dados via controller
  void salvar() async {
    if (_formKey.currentState!.validate()) {
      bool sucesso = await _controller.salvarCliente(
        nomeController.text,
        emailController.text,
        cpfController.text,
        cidadeController.text,
        estadoController.text,
        telefoneController.text,
      );

      // Exibe uma mensagem temporária na tela informando se salvou ou não
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(sucesso ? "Cliente salvo com sucesso!" : "Erro ao salvar"),
        ),
      );

      // Se foi salvo com sucesso, os campos do formulário são limpados
      if (sucesso) {
        nomeController.clear();
        emailController.clear();
        cpfController.clear();
        cidadeController.clear();
        estadoController.clear();
        telefoneController.clear();
      }
    }
  }

  @override
  // Método build retorna a interface do usuário que será exibido
  Widget build(BuildContext context) {
    // Estrutura padrão de uma tela no Flutter
    return Scaffold(
      appBar: AppBar(title: const Text("Cadastro de Cliente")), // Barra superior da tela com o título que será exibido na mesma
      body: Padding(
        padding: const EdgeInsets.all(16), // Adiciona espaçamento interno em todos os lados da tela
        child: Form(
          key: _formKey, // Vincula o formulário a chave de validação
          child: Column(
            children: [
              // Campo de texto para o nome
              TextFormField(
                controller: nomeController,
                decoration: const InputDecoration(labelText: "Nome"),
                validator: (value) =>
                    value!.isEmpty ? "Digite o nome" : null,
              ),
              // Campo de texto para o email
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email"),
                validator: (value) =>
                    value!.isEmpty ? "Digite o email" : null,
              ),
              // Campo de texto para o cpf
              TextFormField(
                controller: cpfController,
                decoration: const InputDecoration(labelText: "Cpf"),
                validator: (value) =>
                    value!.isEmpty ? "Digite o cpf" : null,
              ),
              // Campo de texto para a cidade
              TextFormField(
                controller: cidadeController,
                decoration: const InputDecoration(labelText: "Cidade"),
                validator: (value) =>
                    value!.isEmpty ? "Digite o cidade" : null,
              ),
              // Campo de texto para o estado
              TextFormField(
                controller: estadoController,
                decoration: const InputDecoration(labelText: "Estado"),
                validator: (value) =>
                    value!.isEmpty ? "Digite o estado" : null,
              ),
              // Campo de texto para o telefone
              TextFormField(
                controller: telefoneController,
                decoration: const InputDecoration(labelText: "Telefone"),
                validator: (value) =>
                    value!.isEmpty ? "Digite o telefone" : null,
              ),

              const SizedBox(height: 20), // Espaço entre os campos e o botão
              // Botão que chama a função salvar()
              ElevatedButton(
                onPressed: salvar,
                child: const Text("Salvar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}