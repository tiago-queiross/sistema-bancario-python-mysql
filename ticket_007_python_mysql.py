import mysql.connector

# 1. Conectar ao banco de dados local (XAMPP / MySQL)
conexao = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="banco_tq"
)

cursor = conexao.cursor()

# 2. Executar uma consulta SQL diretamente pelo Python
cursor.execute("SELECT nome, segmento, renda_mensal, score_credito FROM clientes ORDER BY renda_mensal DESC")
resultados = cursor.fetchall()

print("=== BASE DE CLIENTES LIDA DIRETO DO MYSQL ===")
for cliente in resultados:
    nome, segmento, renda, score = cliente
    print(f"Cliente: {nome} | Segmento: {segmento} | Renda: R$ {renda:.2f} | Score: {score}")

# 3. Fechar conexão com segurança
cursor.close()
conexao.close()