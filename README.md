# ApiCatalogo (ExploraAPI)

Aplicativo desenvolvido em Flutter como parte do desafio acadêmico **ExploraAPI**, consumindo uma API pública real via requisições HTTP GET, exibindo uma listagem de personagens e permitindo a navegação para uma tela de detalhes com informações detalhadas.

---

## 👥 Integrantes

* Gustavo Lopes Daitx
* Eduri Vinícius de Mores Gonçalves

---

## 🐉 Tema e API Utilizada

* **Tema:** Catálogo de Personagens de Dragon Ball
* **API Utilizada:** Dragon Ball API
* **Endpoint:** `https://dragonball-api.com/api/characters?limit=10`
* **Método:** `GET`
* **Autenticação:** Nenhuma (API aberta)

---

## 🛠️ Versão do Flutter e Plataformas

* **Versão do Flutter:** Flutter 3.47.1 (Channel stable, Dart 3.13.1)
* **Plataformas Homologadas / Testadas:** 
  * Android
  * Web (Google Chrome)

---

## 🚀 Como Executar o Projeto

### Pré-requisitos
* Flutter SDK instalado e configurado no PATH
* Dispositivo Android (físico ou emulador) ou navegador Google Chrome

### Passo a passo
1. Clone ou acesse o repositório do projeto:
   ```bash
   cd api_catalogo
   ```

2. Obtenha as dependências do projeto:
   ```bash
   flutter pub get
   ```

3. Execute os testes unitários e de widget:
   ```bash
   flutter test
   ```

4. Inicie o aplicativo:
   * No dispositivo conectado padrão:
     ```bash
     flutter run
     ```
   * Especificamente no Google Chrome:
     ```bash
     flutter run -d chrome
     ```
   * Especificamente no Android:
     ```bash
     flutter run -d android
     ```

---

## 📁 Estrutura de Arquivos

O projeto segue estritamente a arquitetura modular solicitada:

```text
lib/
  main.dart                           # Ponto de entrada (MaterialApp, tema Material 3)
  models/
    personagem.dart                   # Modelo de dados e desserialização com normalização
  services/
    api_service.dart                  # Camada de comunicação HTTP com tratamento de erros
  screens/
    lista_personagens_screen.dart     # Tela de listagem com FutureBuilder (4 estados)
    detalhe_personagem_screen.dart    # Tela de detalhes do personagem
test/
  widget_test.dart                    # Testes automatizados de modelo e interface
```

---

## 📋 Requisitos Atendidos

* **R01 (Consumo HTTP e Serviço):** Implementação na classe `ApiService` utilizando `http.get`, validação de `statusCode == 200`, `utf8.decode`, `try/catch` para tratamento de conectividade e conversão para lista de `Personagem`.
* **R02 (Tela de Lista):** `StatefulWidget` com `ListView.builder`, miniaturas com bordas arredondadas e fallback (`Icons.person` / `Icons.broken_image`), nome em destaque, raça e indicador de navegação `Icons.chevron_right`.
* **R03 (Gerenciamento de Estados):** `FutureBuilder` tratando rigorosamente os 4 cenários:
  1. *Carregando:* `CircularProgressIndicator` centralizado com texto `"Carregando..."`.
  2. *Erro:* `Icons.error_outline`, mensagem `"Falha ao carregar os dados"` e botão `"Tentar novamente"`.
  3. *Vazio:* `Icons.inbox` com texto `"Nenhum item encontrado"`.
  4. *Sucesso:* `ListView.builder` interativo.
  * `_futurePersonagens` instanciado no `initState()`.
  * Botão de atualizar (`Icons.refresh`) na `AppBar`.
* **R04 (Navegação):** `Navigator.push` para a tela de detalhes preservando o estado da lista e `Navigator.pop` pelo botão nativo da `AppBar`.
* **R05 (Tela de Detalhe):** `StatelessWidget` com `SingleChildScrollView`, imagem ampliada com fallback, título em destaque e exatamente 4 atributos rotulados: ID (`#<id>`), Raça, Gênero e Ki Base. Nenhuma nova requisição de rede é disparada nesta tela.
* **R06 (Ponto de Entrada):** Único `MaterialApp`, `debugShowCheckedModeBanner: false`, Material 3 ativado e paleta harmônica com `ColorScheme.fromSeed`.
* **Permissões Nativas:** Permissão `android.permission.INTERNET` devidamente declarada no `AndroidManifest.xml`.
