transacoes_dia = [450.00, 12000.00, 180.50, 35000.00, 200.00, 1500.00, 890.00, 18500.00]

total_geral = 0
qtd_alertas = 0

print("=== RELATÓRIO AUTOMÁTICO DE MONITORAMENTO ===")

for valor in transacoes_dia:
    total_geral = total_geral + valor
   
    # Complete aqui: se o valor for maior que 10000,
    # some +1 em qtd_alertas e imprima um alerta com o valor:
    if valor > 10000:
        qtd_alertas = qtd_alertas + 1
        print(f"[ALERTA FRAUDE] Transação alta detectada: R$ {valor:.2f}")

print("---------------------------------------------")
print(f"Volume total processado: R$ {total_geral:.2f}")
print(f"Total de alertas gerados: {qtd_alertas}")
