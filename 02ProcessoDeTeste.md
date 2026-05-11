# Documento 02 - Processo de Teste

### 📅 1. Planejamento de Teste

#### 1.1 Estratégia
**Serão utilizados:**
* Testes de unidade para ViewModels
* Testes de integração para fluxo completo

**Não serão utilizados:**
* Testes com Backend real
* Testes de UI detalhados (layout)

#### 1.2 Ambiente
* Flutter SDK
* Test runner padrão (`flutter test`)
* `FakeAuthService` (sem API real)

#### 1.3 Critérios
**1.3.1 Entrada**
* ViewModels implementados
* Repository implementado
* `FakeService` funcionando
* Requisitos definidos (Documento 01)

**1.3.2 Saída**
* Todos os testes executados
* Resultados registrados
* Falhas identificadas
* Relatório final gerado

---

### 📊 2. Monitoramento e Controle
**Controle de execução**
* **Total:** 9
* **Executados:** 9
* **Aprovados:** 7
* **Reprovados:** 2

---

### 🔍 3. Análise de Teste
* Condições de teste (Baseadas no Documento 01)

---

### 🛠️ 4. Projeto de teste
* Transformar condições de teste em casos de teste

#### CT01 - Cadastro com dados válidos
| Campo | Detalhe |
| :--- | :--- |
| **ID** | CT01 |
| **Condição associada** | Validar cadastro com dados validos |
| **Objetivo** | Verificar se o sistema permite cadastrar um usuário quando nome, email e senha são informados corretamente. |
| **Pré-condição** | O email informado ainda não deve estar cadastrado no `FakeAuthService`. |
| **Dados de entrada** | **Nome:** "Marcelo"<br>**Email:** "marcelo.almeida@unifeob.pro.br"<br>**Senha:** "Senha@123" |
| **Ação** | Executar o método `signUp()` do `SignupViewModel`. |
| **Resultado esperado** | • O usuário deve ser cadastrado com sucesso.<br>• O viewmodel deve gerar a mensagem "Cadastro realizado com sucesso".<br>• O viewmodel deve definir `navigationEvent = goToLogin`. |
| **Tipo de Teste** | Teste de Unidade |

Aqui estão as seções 5 e 6 do seu documento, formatadas para manter o padrão visual dos itens anteriores:

---

### 🛠️ 4. Projeto de teste (Continuação)

#### CT06 - Validar login com dados válidos
| Campo | Detalhe |
| :--- | :--- |
| **ID** | CT06 |
| **Dados de entrada** | **Email:** "teste@email.com"<br>**Senha:** "Senha@123" |
| **Ação** | Executar o método `login()` |
| **Resultado esperado** | `navigationEvent = goToHome` |

---

### 💻 5. Implementação de teste

**Estrutura de arquivos:**
* `test/login_viewmodel_test.dart`
* `test/signup_viewmodel_test.dart`

**Código de teste:**
> Estrutura de testes

---

### 🚀 6. Execução de teste
Rodar os testes

**Resultados**
* `flutter test`

**Registro:**
* **CT01** - Passou
* **CT02** - Passou
* **CT03** - Falhou
* **...**

---

### 🏁 7. Conclusão de teste
* **Análise Final**