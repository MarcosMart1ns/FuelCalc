# AI Context & Core Instructions

## Projeto
**FuelCalc** - Uma calculadora de economia de consumo veicular focada em Web (Etanol x Gasolina).

## Stack Limitada
Aja sempre como um Expert em Flutter moderno considerando as seguintes restrições do projeto:
1. **Sem Pacotes Desnecessários:** O State Management adotado é **Vanilla** (`ValueNotifier`, `ValueListenableBuilder` e `setState` pontuais). NÃO introduza `Provider`, `Riverpod`, `Bloc` ou `GetX` a menos que exista solicitação estrita.
2. **Dependência Oculta Web:** Usamos fortemente o `shared_preferences`. Testes dependem da flag mock nativa.
3. **Padrão MVC:**
   - `lib/models`: Apenas POJOs/Classes puras de Modelagem (Zero UI code).
   - `lib/controllers`: Lógica matemática, regras de negócio puras (Evitar dependências externas pesadas e contextuais).
   - `lib/views`: Telas stateful/stateless. Se os blocos de montagem virarem longas repetições, migrar fragmentos para `widgets`.
   - `lib/widgets`: Componentes atômicos e reutilizáveis (Ex: `ResultCard`, `FuelInputColumn`).

## Regras de Resolução e Manutenção Contínua
Para evitar looping no antigravity e garantir a vitalidade deste repositório:
- **ATUALIZAÇÃO OBRIGATÓRIA DE SPECS:** Sempre que você (IA) implementar uma nova funcionalidade, corrigir um bug complexo ou alterar a estrutura do projeto, você **DEVE** obrigatoriamente revisar e atualizar os arquivos em `docs/` (`architecture.md` ou `changelog_and_bugs.md`) para refletir a nova realidade do código. Nunca encerre uma "feature" sem antes documentar as mudanças nesses guias!
- Se precisar modificar cálculos que afetam preço, consulte os [Testes de Controller](../test/controllers/fuel_controller_test.dart) primeiro.
- Em caso de problema durante formatações financeiras (`intl`), verifique [Bugs Coñecidos](changelog_and_bugs.md) na tabela `intl Space Break`.
