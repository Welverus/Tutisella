# 多语言（Lang）

当你想让应用支持多种语言时，将文本逐一复制到各个页面中会增加维护难度。此外，还需要为每种语言设置独立的页面路径、根据浏览器语言进行重定向，并更新站点地图（`sitemap.xml`）。

Tutisella! 通过 `assets/lang/` 下的 JSON 词典、自动语言前缀路由以及 `Lang` 类，将这一整套流程整合为一个统一的体系。

## 1. 准备语言文件

在项目根目录的 `assets/lang/` 文件夹内，为每一种支持的语言代码创建一个 JSON 文件。

例如 `assets/lang/tr.json`：

```json
{
  "nav_home": "Ana Sayfa",
  "nav_docs": "Dökümanlar",
  "welcome_user": "Hoş geldin, {name}!"
}
```

以及 `assets/lang/en.json`：

```json
{
  "nav_home": "Home",
  "nav_docs": "Documentation",
  "welcome_user": "Welcome, {name}!"
}
```

文件名必须与小写的语言代码（`tr.json`、`en.json`、`de.json`）保持一致。

## 2. 在 `init()` 中启用语言

要启用多语言支持，请在 `Tutisella().init` 中传入 `languages` 和 `defaultLanguage` 参数。

```dart
import 'package:tutisella/tutisella.dart';

import 'app.dart';

void main() {
  Tutisella().init(
    pages,
    systemLanguage: .trTR,
    defaultLanguage: 'tr',
    languages: ['tr', 'en', 'de'],
  );
}
```

| 参数 | 类型 | 说明 |
|---|---|---|
| `languages` | `List<String>` | 支持的语言代码列表。为空时表示关闭多语言功能。 |
| `defaultLanguage` | `String?` | 默认兜底语言代码。未指定时默认选择列表中的第一项。 |
| `systemLanguage` | `PrintLang` | 指定 Tutisella! 服务器与编译器控制台日志的语言。 |

### `systemLanguage`（`PrintLang`）可选项

开发者控制台输出内置支持以下语言：`.trTR`、`.enEN`、`.deDE`、`.frFR`、`.zhCN`、`.ptPT`、`.arSA`、`.hiIN`、`.azAZ`、`.koKR`、`.jaJP`。

## 3. 读取文本与切换语言（`Lang`）

在页面和结构模板中读取文本时，请使用 `Lang.get` 替代固定字符串。

```dart
.h1(Lang.get('nav_home'))
.p(Lang.get('welcome_user', {'name': 'Ada'}))
```

如果当前语言文件中找不到请求的键，Tutisella! 会先查找 `defaultLanguage` 词典；若仍不存在，则直接返回该键本身。这样可以避免因翻译缺失而出现空白页面。

### 可用的 `Lang` 成员

| 成员 | 类型 | 说明 |
|---|---|---|
| `Lang.current` | `String` | 当前激活的语言代码（如 `"tr"`、`"en"`）。 |
| `Lang.defaultCode` | `String` | 作为兜底配置定义的默认语言代码。 |
| `Lang.supported` | `List<String>` | 已配置的受支持语言代码列表。 |
| `Lang.get(key, [params])` | `String` | 从词典读取翻译文本，并填充 `{param}` 占位符。 |
| `Lang.set(code)` | `Future<bool>` | 在浏览器中切换当前语言，并跳转到对应的语言地址。 |

在浏览器中通过按钮或选择器切换语言时，只需调用 `Lang.set` 即可：

```dart
.button(
  text: 'English',
  onClick: (details) async {
    await Lang.set('en');
  },
)
```

`Lang.set` 会保留当前页面路径，仅更新开头的语言前缀（例如从 `/tr/docs` 切换到 `/en/docs`）。

## 4. 路由重定向、`handle` 与 SEO

配置 `languages` 列表后，Tutisella! 会自动完成以下处理：

- **自动重定向：** 当用户访问不带语言前缀的 `/` 或 `/docs` 地址时，系统会检查浏览器的 `Accept-Language` 请求头；匹配到的第一种语言（若无匹配则使用 `defaultLanguage`）将被选中，并重定向至 `/tr` 或 `/en/docs`。
- **`handle` 兼容性：** 在服务端调用 `handle` 之前，地址开头的语言前缀会被自动剥离。也就是说，请求 `/tr/docs/theme` 时，`handle` 中的 `request.url.pathSegments` 会直接为 `['docs', 'theme']`，无需为每种语言单独编写 `if/switch`。
- **SEO 与 `sitemap.xml`：** HTML 文档的 `lang` 属性会自动设置为当前语言，并且 `sitemap.xml` 会自动为每个页面生成全部语言版本的条目。

## 5. 服务端与客户端

`Lang.get`、`Lang.current`、`Lang.defaultCode` 和 `Lang.supported` 在服务端和浏览器中的行为完全一致。当前激活的语言词典会由服务端安全地传递到页面中。

`Lang.set` 则仅在浏览器中有效。如果在服务端调用，系统会输出警告日志并返回 `false`。

## 6. 常见错误

**我已经创建了 `assets/lang/en.json`，但翻译没有显示。**
请确认已经在 `Tutisella().init` 的 `languages: ['tr', 'en']` 列表中添加了 `'en'`，并且该 JSON 文件是有效的 JSON 对象（`{...}`）。

**`Lang.get('merhaba')` 在页面上只显示 `'merhaba'`。**
这说明该键在当前语言文件和默认语言文件中都未找到。请检查 JSON 文件中键名的拼写。

**我尝试在 `handle` 中匹配 `/tr/docs`，但没有生效。**
Tutisella! 会在进入 `handle` 前自动移除语言前缀。你应该在不包含语言代码的 `/docs` 路径上进行路由匹配。

**带参数的文本中 `{name}` 没有被替换。**
请确保 `Lang.get('welcome_user', {'name': 'Ada'})` 中传入的参数键名与 JSON 文件里花括号内的名称完全一致。

## 总结

| 需求 | 使用方式 |
|---|---|
| 存放词典文件 | `assets/lang/<code>.json` |
| 启用多语言 | `Tutisella().init(..., languages:, defaultLanguage:)` |
| 选择控制台日志语言 | `systemLanguage: .trTR` |
| 读取翻译文本 | `Lang.get('anahtar', {'param': deger})` |
| 切换当前语言 | `await Lang.set('en')` |
| 获取当前语言和支持的语言 | `Lang.current`、`Lang.supported` |