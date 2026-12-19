# Multilíngue (Lang)

Quando você deseja oferecer sua aplicação em vários idiomas, copiar os textos um a um para dentro das páginas dificulta a manutenção. Além disso, é necessário configurar rotas separadas para cada idioma, redirecionar de acordo com o idioma do navegador e atualizar o mapa do site (`sitemap.xml`).

O Tutisella! reúne todo esse processo em um único sistema com dicionários JSON em `assets/lang/`, rotas automáticas com prefixo de idioma e a classe `Lang`.

## 1. Preparar os arquivos de idioma

Dentro da pasta `assets/lang/` na raiz do projeto, crie um arquivo JSON para cada código de idioma que você oferece suporte.

Por exemplo, `assets/lang/pt.json`:

```json
{
  "nav_home": "Página Inicial",
  "nav_docs": "Documentação",
  "welcome_user": "Bem-vindo, {name}!"
}
```

E `assets/lang/en.json`:

```json
{
  "nav_home": "Home",
  "nav_docs": "Documentation",
  "welcome_user": "Welcome, {name}!"
}
```

Os nomes dos arquivos devem corresponder aos códigos de idioma em letras minúsculas (`pt.json`, `en.json`, `de.json`).

## 2. Ativar os idiomas dentro de `init()`

Para ativar os idiomas, passe os parâmetros `languages` e `defaultLanguage` para `Tutisella().init`.

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    systemLanguage: .ptPT,
    defaultLanguage: 'pt',
    languages: ['pt', 'en', 'de'],
  );
}
```

| Parâmetro | Tipo | Descrição |
|---|---|---|
| `languages` | `List<String>` | Lista de códigos de idioma suportados. Se estiver vazia, o suporte multilíngue fica desativado. |
| `defaultLanguage` | `String?` | Código do idioma padrão de fallback. Se não for informado, o primeiro elemento da lista é escolhido. |
| `systemLanguage` | `PrintLang` | Define o idioma dos logs de console do servidor e do compilador do Tutisella!. |

### Opções de `systemLanguage` (`PrintLang`)

Para as saídas de console para desenvolvedores, os seguintes idiomas têm suporte integrado: `.trTR`, `.enEN`, `.deDE`, `.frFR`, `.zhCN`, `.ptPT`, `.arSA`, `.hiIN`, `.azAZ`, `.koKR`, `.jaJP`.

## 3. Ler textos e alternar idioma (`Lang`)

Ao ler textos dentro de páginas e esquemas, use `Lang.get` em vez de strings fixas.

```dart
.h1(Lang.get('nav_home'))
.p(Lang.get('welcome_user', {'name': 'Ada'}))
```

Se a chave solicitada não for encontrada no arquivo do idioma ativo, o Tutisella! verifica primeiro o dicionário de `defaultLanguage`; se também não estiver lá, retorna a própria chave. Assim, não ocorre uma tela em branco por causa de uma tradução ausente.

### Membros disponíveis de `Lang`

| Membro | Tipo | Descrição |
|---|---|---|
| `Lang.current` | `String` | Código do idioma ativo no momento (como `"pt"`, `"en"`). |
| `Lang.defaultCode` | `String` | Código do idioma padrão definido como fallback. |
| `Lang.supported` | `List<String>` | Lista definida de códigos de idioma suportados. |
| `Lang.get(key, [params])` | `String` | Lê a tradução do dicionário e preenche os campos `{param}`. |
| `Lang.set(code)` | `Future<bool>` | Altera o idioma ativo no navegador e navega para o endereço do idioma correspondente. |

Para alterar o idioma com um botão ou seletor no navegador, basta chamar `Lang.set`:

```dart
.button(
  text: 'English',
  onClick: (details) async {
    await Lang.set('en');
  },
)
```

`Lang.set` preserva o caminho da página atual e atualiza apenas o prefixo de idioma no início (por exemplo, passa de `/pt/docs` para `/en/docs`).

## 4. Redirecionamento de endereço, `handle` e SEO

Quando a lista `languages` é definida, o Tutisella! executa automaticamente as seguintes ações:

- **Redirecionamento automático:** Quando o usuário acessa `/` ou `/docs` sem prefixo de idioma, o cabeçalho `Accept-Language` do navegador é verificado; o primeiro idioma correspondente (ou `defaultLanguage`, caso não haja correspondência) é selecionado e ocorre o redirecionamento para `/pt` ou `/en/docs`.
- **Compatibilidade com `handle`:** No lado do servidor, antes de chamar `handle`, o prefixo de idioma no início do endereço é removido. Ou seja, em uma requisição `/pt/docs/theme`, o valor de `request.url.pathSegments` dentro de `handle` chega diretamente como `['docs', 'theme']`; você não precisa escrever um `if/switch` separado para cada idioma.
- **SEO e `sitemap.xml`:** O atributo `lang` do documento HTML é ajustado para o idioma ativo e a saída de `sitemap.xml` é gerada automaticamente com todos os idiomas para cada página.

## 5. Servidor e cliente

`Lang.get`, `Lang.current`, `Lang.defaultCode` e `Lang.supported` funcionam da mesma forma tanto no servidor quanto no navegador. O dicionário do idioma ativo é transferido com segurança do servidor para a página.

Já `Lang.set` funciona apenas no navegador. Se for chamado no servidor, registra um log de aviso e retorna `false`.

## 6. Erros frequentes

**Criei `assets/lang/en.json`, mas as traduções não aparecem.**
Certifique-se de ter adicionado o código `'en'` à lista `languages: ['pt', 'en']` em `Tutisella().init` e de que o arquivo JSON é um objeto JSON válido (`{...}`).

**`Lang.get('ola')` exibe apenas `'ola'` na tela.**
Isso significa que a chave não foi encontrada nem no arquivo do idioma ativo nem no arquivo do idioma padrão. Verifique a grafia da chave no arquivo JSON.

**Tentei capturar `/pt/docs` dentro de `handle`, mas não funcionou.**
O Tutisella! remove automaticamente o prefixo de idioma antes do `handle`. Você deve verificar o roteamento por `/docs` sem o código do idioma.

**Em um texto com parâmetro, `{name}` não foi substituído.**
Certifique-se de que a chave informada em `Lang.get('welcome_user', {'name': 'Ada'})` seja exatamente igual ao nome dentro das chaves no arquivo JSON.

## Resumo

| Necessidade | Use |
|---|---|
| Armazenar os arquivos de dicionário | `assets/lang/<code>.json` |
| Ativar o suporte multilíngue | `Tutisella().init(..., languages:, defaultLanguage:)` |
| Escolher o idioma dos logs de console | `systemLanguage: .ptPT` |
| Ler texto traduzido | `Lang.get('chave', {'param': valor})` |
| Alterar o idioma ativo | `await Lang.set('en')` |
| Consultar os idiomas ativo e suportados | `Lang.current`, `Lang.supported` |