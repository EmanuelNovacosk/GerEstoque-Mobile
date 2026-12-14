# Ger Estoque Mobile (`v0.1.0`)

**Aplicativo companheiro 100% offline (Wi-Fi local) do Ger Estoque para transformar celulares da loja em leitor de código de barras sem fio, consulta de preços e painel do dono — sem internet e sem nuvem.**

> **Importante:** este repositório é a central oficial de **downloads (Releases)** e **guias de uso** do Ger Estoque Mobile. Para baixar o programa principal de computador (Windows e Linux), acesse o [Ger Estoque (Desktop)](https://github.com/EmanuelNovacosk/GerEstoque-Public).

---

## Baixar Ger Estoque Mobile (`v0.1.0`)

### Android (do Android 6.0 até o Android atual)
Um único arquivo **`.apk` universal** funciona em celulares antigos (Android 6.0 Marshmallow, 32 bits) até os modelos mais atuais (Android 15/16, 64 bits):

**[Baixar Ger Estoque Mobile v0.1.0 (Android 6.0+)](../../releases/latest)**

- **Arquivo oficial:** `Ger-Estoque-Mobile_0.1.0_android6+.apk`
- **Verificação de integridade:** `SHA256SUMS-mobile.txt` disponível nos anexos da Release
- **Passo a passo completo:** [Como instalar no Android](./docs/INSTALAR-ANDROID.md)

### iPhone e iPad (Apple / iOS)
Dispositivos Apple (iOS) não instalam arquivos `.apk`, mas o **Ger Estoque Mobile funciona no iPhone e iPad direto pelo Safari**, sem precisar da App Store e sem pagar taxa extra:

- Basta abrir o endereço local exibido no PC (ex.: `http://192.168.0.15:4848`) no **Safari** e tocar em **Compartilhar → Adicionar à Tela de Início**.
- **Passo a passo completo:** [Como usar no iPhone e iPad (iOS)](./docs/USAR-NO-IPHONE-IOS.md)

---

## Como funciona sendo 100% Offline

```
PC da Loja (Ger Estoque)  <── Roteador Wi-Fi da Loja ──>  Celular (Android ou iPhone)
```

1. **Sem internet e sem nuvem:** o celular conversa direto com o computador pelo Wi-Fi local da loja. Mesmo se a internet da rua cair, tudo continua funcionando.
2. **Desligado por padrão:** o servidor local no PC só liga quando o dono autoriza usando o **PIN do Proprietário**.
3. **Pareamento seguro em 10 segundos:** o PC gera um **QR Code de uso único** que expira em **2 minutos**.
4. **3 perfis de permissão escolhidos pelo dono:**
   - **Leitor (Scanner):** bipa códigos de barras direto para o Caixa do PC e consulta preço/estoque. *Não vê faturamento nem fiado.*
   - **Operador:** leitor de códigos + consulta e conferência de estoque no balcão.
   - **Dono:** tudo acima + **Resumo do Dono** (faturamento do dia, total no fiado em aberto e últimos eventos da auditoria).
5. **Revogação em 1 clique:** se um funcionário sair da loja ou o celular for perdido, o dono clica em **Revogar acesso** no PC e o aparelho é bloqueado na hora (com registro `CRITICAL` na Trilha de Auditoria).

---

## Guias Práticos

- [Como funciona no Wi-Fi local (Offline)](./docs/COMO-FUNCIONA-OFFLINE.md)
- [Como instalar no Android (Android 6.0 ao atual)](./docs/INSTALAR-ANDROID.md)
- [Como usar no iPhone e iPad (Apple / iOS)](./docs/USAR-NO-IPHONE-IOS.md)

---

## Compatibilidade Resumida

| Plataforma | Como usar | Câmera para EAN-13 / QR | Versão mínima |
|---|---|---|---|
| **Android (APK oficial)** | 1 único `.apk` universal na aba Releases | Sim (leitura nativa) | Android 6.0 (API 23) até o atual |
| **Android (Navegador)** | Chrome no endereço local do PC | Digitação / leitor Bluetooth | Qualquer navegador moderno |
| **iPhone / iPad (iOS)** | Safari → Adicionar à Tela de Início | Digitação / leitor Bluetooth* | iOS 13+ |

*\*Por padrão de segurança da Apple, o Safari bloqueia acesso direto à câmera em endereços locais `http://`. Para leitura por câmera nativa em 1 clique, recomenda-se o APK oficial em qualquer celular Android 6.0+.*
