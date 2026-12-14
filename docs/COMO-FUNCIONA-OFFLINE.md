# Como o Ger Estoque Mobile Funciona 100% Offline

O Ger Estoque Mobile foi projetado para o dia a dia do balcão: **nenhum dado da loja vai para a nuvem**, não existe mensalidade de servidor e o sistema não para quando a internet cai.

---

## Arquitetura simples

```
[ PC da Loja ]  <====  Wi-Fi local (roteador)  ====>  [ Celular ]
   SQLite local                                        Leitor / Consulta / Dono
```

- O próprio **Ger Estoque** no PC abre um servidor local leve na porta `4848` apenas quando o dono liga a função.
- Quando está desligado (padrão), o consumo de memória e CPU é **zero** e nenhuma porta fica aberta.

---

## Perfis de acesso (controle total do dono)

| Perfil | Bipar código para o Caixa | Consultar preço e estoque | Ver faturamento, fiado e auditoria |
|---|---|---|---|
| **Leitor (Scanner)** | Sim | Sim | **Bloqueado** |
| **Operador** | Sim | Sim | **Bloqueado** |
| **Dono** | Sim | Sim | **Liberado** |

---

## Segurança e Revogação
- **Trava por PIN do Proprietário:** ninguém consegue ligar o servidor, gerar QR Code ou conectar um celular sem o PIN do dono.
- **QR Code temporário:** expira automaticamente em **2 minutos** e só funciona **1 única vez**.
- **Revogação imediata:** perdeu o celular ou o funcionário saiu? Basta clicar em **Revogar acesso** em **Configurações → App Mobile** (com PIN). O celular perde o acesso na mesma hora e a ação fica gravada na **Trilha de Auditoria**.
