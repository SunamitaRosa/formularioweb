const EXPRESS = require('express'); // Importa o servidor HTTP
const CORS = require('cors'); // Importa o acesso externo
const BD = require('./banco_de_dados'); // Importa a conexão com o MySQL

// Servidor é criado na porta 3000
const APP = EXPRESS();
const PORTA = 3000;

APP.use(CORS()); // Permite acesso ao Flutter
APP.use(EXPRESS.json()); // Permite receber dados no formato JSON

// Função para salvar dados do formulário
APP.post('/addClientes', (req, res) => {
    const { nome, cpf, cidade, estado, email, telefone } = req.body; // Leitura dos dados da requisição
    const QUERY = `INSERT INTO clientes (nome, cpf, cidade, estado, email, telefone) VALUES (?, ?, ?, ?, ?, ?)`; // ? recebem os valores inseridos
    
    //Tratamento de erro para consulta no banco de dados
    BD.query(QUERY, [nome, cpf, cidade, estado, email, telefone], (err, result) => {
        if (err) {
            console.error("Erro ao inserir no banco:", err);
            return res.status(500).json({ error: err.message });
        }
        res.json({ message: 'Cliente adicionado!', id: result.insertId });
    });
});

// Função para listar os clientes cadastrados
APP.get('/listarClientes', (req, res) => {
    BD.query('SELECT * FROM clientes', (err, results) => {
        if (err) return res.status(500).send(err);
        res.json(results);
    });
});

// Executa o servidor na porta 3000 e exibe no console
APP.listen(PORTA, () => console.log(`Servidor rodando em http://localhost:${PORTA}`));