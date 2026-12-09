import mysql.connector
import csv

# 1. Conectar ao MySQL
conexao = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="banco_tq"
)
cursor = conexao.cursor()

# 2. Buscar dados cruzados de clientes e contas
consulta = """
SELECT c.nome, c.segmento, ct.numero_conta, ct.tipo_conta, ct.saldo
FROM clientes AS c
INNER JOIN contas AS ct ON c.id_cliente = ct.id_cliente
ORDER BY ct.saldo DESC
"""
cursor.execute(consulta)
linhas = cursor.fetchall()

# 3. Exportar o resultado para um arquivo CSV (compatível com Excel)
with open("relatorio_contas_banco_tq.csv", mode="w", newline="", encoding="utf-8-sig") as arquivo:
    escritor = csv.writer(arquivo, delimiter=";")
   
    # Escreve o cabeçalho da planilha
    escritor.writerow(["Nome do Cliente", "Segmento", "Conta", "Tipo", "Saldo (R$)"])
   
    # Escreve cada linha vinda do banco
    for linha in linhas:
        escritor.writerow(linha)

print(f"Sucesso! Relatório gerado com {len(linhas)} contas no arquivo 'relatorio_contas_banco_tq.csv'.")

cursor.close()
conexao.close()