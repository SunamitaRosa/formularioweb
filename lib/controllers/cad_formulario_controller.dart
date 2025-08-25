import 'package:http/http.dart' as http; // Importa a biblioteca http para requisões HTTP
import 'dart:convert'; // Importa a biblioteca padrão do DART para manipulação do JSON

// Define o endereço da API do backend
class CadFormularioController {
  final String baseUrl = "http://localhost:3000";
  
  // Função assincrona que indica se o cliente foi salvo ou não
  // e que faz o servidor aguardar a resposta para continuar
  Future<bool> salvarCliente(String nome, String email, String cpf, String cidade, String estado, String telefone) async { 
    final response = await http.post(
      Uri.parse("$baseUrl/addClientes"), // Converte a URL da API em um objeto URI
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"nome": nome, "email": email, "cpf": cpf, "cidade": cidade, "estado": estado, "telefone": telefone}),
    );
    return response.statusCode == 200;
  }

  // Função assincrona (não bloqueia a execução do programa)
  // que retorna uma lista dos clientes cadastrados
  Future<List<Map<String, dynamic>>> listarClientes() async {
    // Converte a URL da API em um objeto URI para retornar os clientes salvos no banco
    final response = await http.get(Uri.parse("$baseUrl/listClientes")); 
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      // Converte os itens do map para uma lista
      return data.map((item) => {
        "id": item["id"],
        "nome": item["nome"],
        "email": item["email"],
        "cpf": item["cpf"],
        "cidade": item["cidade"],
        "estado": item["estado"],
        "telefone": item["telefone"]
      }).toList();
    } else {
      return []; // Se a requisição falhar, retorna uma lista vazia
    }
  }
}