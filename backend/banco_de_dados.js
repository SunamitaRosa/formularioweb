// Importa a biblioteca mysql2
const MYSQL = require('mysql2');

// Cria a conexão com o MySQL
const CONNECTION = MYSQL.createConnection({
    host: 'localhost', // Endereço do banco
    user: 'root',       // Usuário do banco
    password: '1234',  //  Senha do banco
    database: 'cadastro_formulario' // Nome do banco
});

// Tratamento para erro de conexão
CONNECTION.connect((err) => {
    if (err) {
        console.error('Erro ao conectar no MySQL:', err);
    } else {
        console.log('Conectado ao MySQL!');
    }
});

// Exporta a conexão para que outros arquivos possam usar
module.exports = CONNECTION;