# Especificação Técnica e Guia de Implementação — Projeto `ApiCatalogo` (ExploraAPI)

> **Instrução para a IA:** Você deve atuar como um engenheiro de software especialista em Flutter e Dart. Leia este documento integralmente antes de gerar qualquer código. Execute cada etapa respeitando rigorosamente a arquitetura, os nomes de arquivos, os requisitos funcionais e as restrições de pacotes definidas abaixo.

---

## 1. Visão Geral e Restrições de Escopo
* **Objetivo:** Desenvolver o aplicativo Flutter **ApiCatalogo** (desafio acadêmico *ExploraAPI*), que consome uma API pública real via HTTP GET, exibe uma listagem de itens e permite navegar para uma tela de detalhes.
* **Tema Escolhido:** Personagens de Dragon Ball (*Dragon Ball API*).
* **Plataformas Alvo:** Android e/ou Web (Chrome).
* **Dependências Permitidas:** Apenas o SDK do Flutter (`material.dart`) e o pacote oficial `http`.
* **Restrições Estritas:**
  * **NÃO** utilize gerenciadores de estado externos (Provider, Bloc, Riverpod, GetX, MobX). Use apenas `StatefulWidget`, `setState` e `FutureBuilder`.
  * **NÃO** utilize bancos de dados locais (SQLite, Hive, SharedPreferences), Firebase, autenticação ou mocks/listas estáticas. Os dados devem vir 100% da requisição HTTP em tempo real.
  * **NÃO** implemente paginação; uma única requisição inicial de 10 itens é suficiente.

---

## 2. Especificação da API e Modelo de Dados

### 2.1. Endpoint
* **Método:** `GET`
* **URL:** `https://dragonball-api.com/api/characters?limit=10`
* **Autenticação:** Nenhuma (API pública aberta).

### 2.2. Estrutura do JSON e Mapeamento (`fromJson`)
A resposta HTTP 200 retorna um objeto JSON onde a lista de personagens está aninhada dentro da chave `"items"`.

Exemplo de estrutura esperada:
```json
{
  "items": [
    {
      "id": 1,
      "name": "Goku",
      "ki": "60.000.000",
      "race": "Saiyan",
      "gender": "Male",
      "image": "https://dragonball-api.com/characters/goku_normal.webp"
    }
  ]
}
```

**Regras de Normalização no `factory Personagem.fromJson(Map<String, dynamic> json)`:**
* `id`: `int` (usar `json['id'] ?? 0`).
* `name`: `String` (se nulo ou vazio, assumir `"Não informado"`).
* `image`: `String` (se nulo, assumir `""` — string vazia para ser tratada pelo fallback visual).
* `race`: `String` (se nulo ou vazio, assumir `"Não informado"`).
* `gender`: `String` (se nulo ou vazio, assumir `"Não informado"`).
* `ki`: `String` (se nulo ou vazio, assumir `"Não informado"`).

---

## 3. Arquitetura e Estrutura de Pastas

A IA deve criar e organizar os arquivos dentro de `lib/` seguindo exatamente esta hierarquia:

```text
lib/
  main.dart
  models/
    personagem.dart
  services/
    api_service.dart
  screens/
    lista_personagens_screen.dart
    detalhe_personagem_screen.dart
```

---

## 4. Requisitos Funcionais Detalhados (R01 a R06)

### R01 — Consumo HTTP e Serviço (`lib/services/api_service.dart`)
* Criar uma classe `ApiService` com um método assíncrono `Future<List<Personagem>> fetchPersonagens()`.
* Utilizar `http.get(Uri.parse('https://dragonball-api.com/api/characters?limit=10'))` com `async/await`.
* Verificar se `response.statusCode == 200`. Caso seja diferente, lançar uma `Exception('Erro ao carregar dados: Status ${response.statusCode}')`.
* Envolver a chamada em bloco `try / catch` para capturar falhas de rede (ex: sem conexão com a internet) e relançar uma exceção amigável.
* Decodificar o corpo com `jsonDecode(utf8.decode(response.bodyBytes))` (garantindo suporte a acentuação), acessar `data['items'] as List` e mapear cada item com `Personagem.fromJson`.

### R02 — Tela de Lista (`lib/screens/lista_personagens_screen.dart`)
* Deve ser um `StatefulWidget`.
* Exibir um título na `AppBar` (ex: `"ExploraAPI — Dragon Ball"`).
* Renderizar a lista utilizando `ListView.builder`.
* Cada item da lista deve ser um `Card` ou `ListTile` estilizado contendo:
  * **Imagem em miniatura** (ex: 60x60 com bordas arredondadas) carregada via `Image.network`.
  * **Tratamento de erro de imagem:** Se `personagem.image.isEmpty` ou se ocorrer erro no download (`errorBuilder`), exibir um `Container` com um ícone substituto (`Icons.person` ou `Icons.broken_image`).
  * **Nome do personagem** (`personagem.name`) em negrito/destaque.
  * **Atributo secundário:** Raça (`personagem.race`).
  * **Indicador visual de ação:** Ícone `Icons.chevron_right` à direita.

### R03 — Gerenciamento de Estados com `FutureBuilder`
* Declarar `late Future<List<Personagem>> _futurePersonagens;` no estado da `ListaPersonagensScreen`.
* Inicializar `_futurePersonagens = _apiService.fetchPersonagens();` **exclusivamente dentro do `initState()`**. Nunca instanciar o `Future` diretamente dentro do método `build()`.
* Adicionar um `IconButton(icon: Icon(Icons.refresh), tooltip: 'Atualizar')` na `AppBar` que atualiza a lista executando `setState(() { _futurePersonagens = _apiService.fetchPersonagens(); });`.
* Configurar o `FutureBuilder<List<Personagem>>` para tratar obrigatoriamente os 4 cenários:
  1. **Carregamento (`snapshot.connectionState == ConnectionState.waiting`):** Exibir `CircularProgressIndicator` centralizado acompanhado do texto `"Carregando..."`.
  2. **Erro (`snapshot.hasError`):** Exibir ícone de alerta (`Icons.error_outline`), a mensagem `"Falha ao carregar os dados"` e um botão `ElevatedButton` com o texto `"Tentar novamente"` que dispara o recarregamento via `setState`.
  3. **Lista Vazia (`!snapshot.hasData || snapshot.data!.isEmpty`):** Exibir ícone ilustrativo (`Icons.inbox`) e o texto exato `"Nenhum item encontrado"`.
  4. **Sucesso:** Retornar o `ListView.builder` populado.

### R04 — Navegação entre Telas
* No evento `onTap` de cada item da lista, navegar utilizando:
  ```dart
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => DetalhePersonagemScreen(personagem: personagem),
    ),
  );
  ```
* A tela de detalhe deve utilizar a seta padrão de voltar da `AppBar` (`Navigator.pop`), preservando o estado da tela de lista sem empilhar novas telas e sem disparar uma nova requisição à API ao voltar.

### R05 — Tela de Detalhe (`lib/screens/detalhe_personagem_screen.dart`)
* Deve ser um `StatelessWidget` que recebe `final Personagem personagem;` via construtor.
* **Não** realizar nenhuma nova requisição HTTP nesta tela.
* Utilizar `SingleChildScrollView` no corpo (`body`) para evitar erros de overflow em telas menores.
* Exibir os seguintes elementos organizados de forma limpa e legível:
  1. **Imagem ampliada** no topo (com altura fixa adequada, `BoxFit.contain` ou `cover`, bordas arredondadas e o mesmo `errorBuilder` de fallback da lista).
  2. **Nome do personagem** como título principal em destaque.
  3. **Exatamente 4 atributos com rótulos claros** (incluindo o ID):
     * **ID:** `#${personagem.id}`
     * **Raça:** `${personagem.race}`
     * **Gênero:** `${personagem.gender}`
     * **Ki Base:** `${personagem.ki}`

### R06 — Ponto de Entrada (`lib/main.dart`)
* Deve conter **apenas um** `MaterialApp`.
* Configurar `debugShowCheckedModeBanner: false`.
* Definir um `ThemeData` limpo com paleta harmônica (ex: `ColorScheme.fromSeed(seedColor: Colors.teal)` ou `Colors.deepOrange`) e `useMaterial3: true`.
* Definir `home: const ListaPersonagensScreen()`.

---

## 5. Configurações Nativas e Documentação

### 5.1. Android (`android/app/src/main/AndroidManifest.xml`)
* Garantir que a permissão de internet esteja declarada fora da tag `<application>`:
  ```xml
  <uses-permission android:name="android.permission.INTERNET" />
  ```

### 5.2. Dependências (`pubspec.yaml`)
* Adicionar o pacote `http` na seção `dependencies`:
  ```yaml
  dependencies:
    flutter:
      sdk: flutter
    http: ^1.2.0
  ```

### 5.3. Arquivo `README.md` na raiz do projeto
Gerar um `README.md` estruturado contendo:
* **Título do Projeto:** ApiCatalogo (ExploraAPI)
* **Integrantes:** Espaço reservado `[Inserir nomes completos dos integrantes]`
* **Tema e API Utilizada:** Catálogo de Personagens Dragon Ball (`https://dragonball-api.com/api/characters?limit=10`)
* **Versão do Flutter e Plataforma:** Espaço para versão (`flutter --version`) e plataforma testada (Android / Chrome)
* **Como Executar:** Instruções (`flutter pub get` e `flutter run`)

---

## 6. Checklist de Validação Final (Para a IA revisar antes de concluir)
- [ ] Todos os 5 arquivos `.dart` foram gerados na estrutura correta (`models/`, `services/`, `screens/`, `main.dart`)?
- [ ] Nenhum trecho de código foi abreviado com `// TODO` ou `// ... restante do código`?
- [ ] O `Future` está armazenado no estado e inicializado no `initState()` (e não no `build()`)?
- [ ] Os 4 estados do `FutureBuilder` (Carregando, Erro + Botão Tentar Novamente, Lista Vazia, Sucesso) estão implementados?
- [ ] A tela de detalhe exibe o **ID** além dos outros 3 atributos com rótulos?
- [ ] Todas as imagens possuem fallback (`errorBuilder`) caso a URL falhe ou venha vazia?