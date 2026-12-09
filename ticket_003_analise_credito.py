nome = input("Digite o nome do cliente:")
renda = float(input("Digite a renda mensal (R$):"))
score = int(input("Digite o score de crédito (0 a 1000):"))
parcela = float(input("Digite o valor da parcela desejada (R$):"))

limite_parcela = renda * 0.30

print(f"\n---Parecer de crédito: {nome} ---")
print(f"Parcela máxima permitida (30% da renda): R$ {limite_parcela:.2f}")

if parcela > limite_parcela:
    print("Status: NEGADO - Parcela ultrapassa 30% da renda.")
elif score >= 700:
    print("Status: APROVADO AUTOMATICAMENTE!")    
elif score >= 500:
    print("Status: ANÁLISE MANUAL DO GERENTE")
else: 
    print("Status: NEGADO POR SCORE BAIXO.")        