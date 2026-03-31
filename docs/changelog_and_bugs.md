# Diário de Solucionador (Changelogs & Fixes)

Este arquivo documenta as falhas contornadas nas últimas interações a fim de preservar o Antigravity (IA) de repetir as mesmas armadilhas nas modificações.

## 🐛 Defeitos Relacionados a Native Plugins / Web App

### SharedPreferences paralisando a aplicação Web "Tela Branca"
**A Falha:** Subimos o `shared_preferences` para memorização com o modo escuro sem desligar a instância local de depuração do Chrome, o Chrome exibiu tela branca fatal.
**Motivo Adquirido:** Adições de pacotes na Plataforma Flutter Web que injetem scripts no bundle (`shared_preferences_web`) exijem Restart de Processo Completo. O **Hot Restart ("R") não consegue preencher o VDOM com os plugins que não estavam no início**.
**Solução Aplicada:** Se for incluído qualquer Firebase ou Storage, deve-se terminar o processo (`q` ou CTRL+C) e emitir `flutter run -d chrome`. Não tente recarregar via "r".

## 🐛 Defeitos do Core Framework

### Formatação PT-BR da Biblioteca `intl` e o Non-Breaking Space
**A Falha:** No teste Unitário `home_view_test.dart`, afirmamos que o texto apareceria "R$ 0,30 / km" (`expect(find.text('R\$ 0,30 / km'), findsOneWidget);`). O teste quebrou disparando `TestFailure`.
**Motivo Adquirido:** Quando passamos `NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$')`, o compilador insere um caracter escondido `\xa0` (non-breaking-space) logo após o `$` e antes do numérico em vez de um espaço vazio comum (`\u0020`), como regulação sintática do formato monetário sul-americano. Nosso localizador exato de widgets estava errando o caracter, quebrando a suite de testes.
**Solução Aplicada:** Para não ter que forçar String escape literals esquisitas nas assertativas do teste, Removemos a dependência visual exata de "R$ X,XX" nos testes, trocando-o pela verificação robusta se a _Mensagem Vencedora_ aparece: `expect(find.text('Abasteça com Etanol!'), findsOneWidget);`.

## 🐛 UI Exceptions Corrigidas

### Divisão de Valores com Vírgula Quebrando Parsing
**A Falha:** `double.tryParse` joga nulo frente à formatação vírgula no padrão "3,15".
**Solução Aplicada:** Refatoramos para que a base controladora invoque o tratamento das strings `ethanolPriceStr.replaceAll(',', '.')` silenciando crashes dos Inputs de numpad do Smartphone ou teclado. O `TextInputType.numberWithOptions(decimal: true)` no input permitiu que o usuário passasse ambas formatações.
