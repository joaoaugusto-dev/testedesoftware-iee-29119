# Documento 03 – Plano de Teste

**Projeto:** Auth_29119_App  
**Norma:** ISO/IEC/IEEE 29119-3  
**Tipo:** Teste Funcional

### 1. Objetivo
Definir a abordagem, os recursos e a estratégia para a execução dos testes do fluxo de autenticação do sistema.

### 2. Escopo
Serão testadas as funcionalidades:
- Cadastro de usuário
- Login
- Navegação para Home
- Exibição de mensagens

Não serão testadas:
- integração com backend real
- performance
- segurança

### 3. Itens de Teste
- LoginViewModel
- SignupViewModel
- AuthRepositoryImpl
- FakeAuthService
- Fluxo de navegação ( Login + Home )

### 4. Estratégia de Teste
- Testes de unidade para viewModels
- Testes de integração para fluxo completo
- Uso de FakeAuthService como substituto de backend

### 5. Ambiente de Teste
- Flutter SDK
- Dart SDK
- flutter test

### 6. Critérios de Entrada
- Código implementado
- Requisitos definidos
- Casos de teste definidos

### 7. Critérios de Saída
- Todos os testes executados
- Resultados registrados
- Relatório Final produzido

### 8. Riscos
- Falha na navegação
- Validação incorreta de dados
- Mensagens inconsistentes