# Arquitetura e Estrutura - FuelCalc

## Entendendo as Camadas
Implementamos o projeto **MVC Clássico Simples (Vanilla Dart)** visando máxima reaprovação no Flutter Web sem o excesso inicial de pacotes pesados como Bloc ou Riverpod.

- `models`: Contém estritamente regras limpas (Data Objects).
  - `fuel_data.dart`: Guarda o preço e consumo de um combustível único, encarregado ele mesmo matematicamente de apontar seu próprio _Custo Por KM_.
  - `calculation_result.dart`: Funciona como resposta transacional para exibir na camada gráfica. Retorna a flag enum "quem ganhou", além dos dois objetos avaliados.
- `controllers`: A Ligeira Camada Inteligente.
  - `fuel_controller.dart`: Lida com regras de tratamento de Inputs sujos (conversão segura de vírgula brasileira para ponto flutuante), rejeita divisão por Zero silenciando com `null`, e faz a lógica do vencedor absoluto.
  - `theme_controller.dart`: Instanciável Singleton (no `main.dart`) para gerenciar as cores utilizando a classe abstrata de observação do próprio Flutter, o pacote assíncrono `shared_preferences` para dar memória persistente em disco (cookies de navegador), e emitindo `ThemeMode.dark` / `.light` no seu `ValueNotifier`. O aplicativo se redesenha sozinho através do `ValueListenableBuilder` embrulhando a árvore do `MaterialApp`.
- `views`: Camada de tela stateful/stateless amarrada com a Web. Os Inputs chamam instâncias dos respectivos controllers.
- `widgets`: A Camada Nuclear (Atom), reaproveitada ao longo da aplicação, possuindo como exemplos: `燃料InputColumn`, `CustomTextField` e `ResultCard`.

## Referência Dinâmica de Temas
**Por Favor Não Chumbe Cores!** Todo objeto dentro do `widgets` não usa chamadas fixas do tipo `Colors.black`. Devido ao `ThemeController`, eles interagem diretamente buscando as propriedades auto-adaptáveis: `Theme.of(context).colorScheme.surface`, `onSurface` e demais tokens da Material 3. Elevando isso, conseguimos mudança dark mode imediata.
