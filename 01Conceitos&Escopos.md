# Documento 01 - Conceitos e Escopos de Teste

**Projeto:** `Auth_29119_App`  
**Tecnologia:** `Flutter`  
**Arquitetura:** `MVVM com Provider para DI (Injeção de Dependência)`  
**Norma base:** `ISO/IEC/IEEE 29119-1`

---

### 1. Item de teste
O item de teste deste ciclo e o fluxo de autenticação do aplicativo, composto pelas funcionalidades de cadastro, login e navegação para a tela "Home".

---

### 2. Escopo
Serão testados:
* Cadastro de usuário com nome, email e senha;
* Validação de campos obrigatórios;
* Validação simples de email;
* Cadastro com email já existente;
* Login com credenciais válidas;
* Login com credenciais inválidas;
* Exibição de mensagem ao usuário;
* Navegação para Home após login válido;

---

### 3. Fora de Escopo
* API Real;
* Banco de dados real;
* Firebase;
* Login social;
* Recuperação de senha;
* Performance;
* Segurança;
* Acessibilidade;
* Múltiplos dispositivos físicos;

---

### 4. Glossário

| Termo | Definição |
| :--- | :--- |
| **Item de teste** | Fluxo cadastro/login/home |
| **Base de teste** | Requisitos funcionais definidos para autenticação |
| **Condição de teste** | Situação ou comportamento que precisa ser verificado |
| **Caso de teste** | Conunto de entradas, passos, e resultados esperados. |
| **Teste de unidade** | Teste isolado dos ViewModels |
| **Teste de integração** | Teste de fluxo entre tela, ViewModel, Repository e Navegação |
| **Mock/Fake** | Substituto controlado para dependencias reais. |
| **Evidencia** | Registro do resultado da execução. |

---

### 5. Base de Teste

#### 5.1 Requisitos do cadastro
* **RF01** - O usuário deve conseguir se cadastrar informando nome, email e senha.
* **RF02** - O sistema deve impedir cadastro com campos vazios.
* **RF03** - O sistema deve impedir cadastro com email invalido.
* **RF04** - O sistema deve impedir cadastro com email ja cadastrado.
* **RF05** - Apos cadastro válido, o sistema deve exibir mensagem de sucesso e retornar ao login.

#### 5.2 Requisitos do login
* **RF06** - O usuário deve conseguir fazer login com email e senha válidos.
* **RF07** - O sistema deve impedir login com campos vazios.
* **RF08** - O sistema deve impedir login com credenciais inválidas.
* **RF09** - Apos login válido, o sistema deve navegar para a tela Home.

---

### 6. Tipos de teste
Serão utilizados testes de unidade e testes de integração.

**Os testes de unidade serão aplicados aos ViewModels:**
* LoginViewModel
* SignupViewModel

**Os testes de integração serão aplicados ao fluxo:**
* Cadastro -> Login -> Navegação para Home

---

### 7. Condições iniciais de teste
* **CT01** - Validar cadastro com dados validos
* **CT02** - Validar cadastro com campos vazios
* **CT03** - Validar cadastro com email invalido
* **CT04** - Validar cadastro com email ja cadastrado
* **CT05** - Validar retorno ao login apos cadastro.
* **CT06** - Validar login com dados validos.
* **CT07** - Validar login com campos vazios
* **CT08** - Validar login com credenciais invalidas
* **CT09** - Validar navegação para Home apos login.

### ⚠️ 8. Riscos iniciais

| ID | Risco | Impacto | Prioridade |
| :--- | :--- | :--- | :--- |
| **R01** | Login Válido não navega para Home | Alto | Alta |
| **R02** | Login inválido permite acesso | Alto | Alta |
| **R03** | Cadastro aceita dados inválidos | Médio | Média |
| **R04** | Mensagem de erro não aparece | Médio | Média |
| **R05** | ViewModel não muda o estado corretamente | Médio | Média |
| **R06** | Provider injeta dependência errada no teste de integração | Alto | Alta |

### 🏁 9. Critérios de conclusão
A parte 1 será considerada concluída quando o escopo estiver definido, os requisitos iniciais estiverem listados, as condições de teste estiverem identificadas e os riscos principais estiverem registrados.