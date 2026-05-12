import 'package:auth_29119_app/core/ui/ui_event.dart';
import 'package:auth_29119_app/features/auth/data/repository/auth_repository_impl.dart';
import 'package:auth_29119_app/features/auth/data/service/fake_auth_service.dart';
import 'package:auth_29119_app/features/auth/viewmodel/signup_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late FakeAuthService service;
  late AuthRepositoryImpl repository;
  late SignupViewModel viewmodel;

  setUp(() {
    service = FakeAuthService();
    repository = AuthRepositoryImpl(service);
    viewmodel = SignupViewModel(repository);
  });

  group("SignupViewModel - Testes de Unidade", () {
    test("TC01 - Cadastro com dados válidos", () async {
      //ACT
      await viewmodel.signUp(
        name: "Marcelo",
        email: "marcelo@email.com",
        password: "123456",
      );

      //ASSERT
      expect(
        viewmodel.uiMessage?.message,
        "Cadastro Realizado com sucesso",
      );

      expect(
        viewmodel.authNavigationEvent,
        AuthNavigationEvent.goToLogin,
      );
    });

    test("TC02 - Cadastro com campos vazios", () async {
      //ACT
      await viewmodel.signUp(
        name: "",
        email: "",
        password: "",
      );

      //ASSERT
      expect(
        viewmodel.uiMessage?.message,
        "Preencha todos os campos.",
      );

      expect(
        viewmodel.authNavigationEvent,
        AuthNavigationEvent.none,
      );
    });

    test("TC03 — Cadastro com e-mail inválido", () async {
      //ACT
      await viewmodel.signUp(
        name: "Marcelo",
        email: "marceloemail.com",
        password: "123123",
      );

      //ASSERT
      expect(
        viewmodel.uiMessage?.message,
        "Informe um email valido",
      );

      expect(
        viewmodel.authNavigationEvent,
        AuthNavigationEvent.none,
      );
    });

    test("TC04 — Cadastro duplicado", () async {
      //ARRANGE
      await viewmodel.signUp(
        name: "Marcelo",
        email: "marcelo@email.com",
        password: "123123",
      );

      viewmodel.clearMessage();
      viewmodel.clearNavigation();

      //ACT
      await viewmodel.signUp(
        name: "Ciacco",
        email: "marcelo@email.com",
        password: "123123",
      );

      //ASSERT
      expect(
        viewmodel.uiMessage?.message,
        "E-mail já cadastrado",
      );

      expect(
        viewmodel.authNavigationEvent,
        AuthNavigationEvent.none,
      );
    });
    test("TC05 — Retorno ao login após cadastro", () async {
      //ACT
      await viewmodel.signUp(
        name: "Ciacco",
        email: "marcelo@email.com",
        password: "123123",
      );

      //ASSERT
      expect(
        viewmodel.authNavigationEvent,
        AuthNavigationEvent.goToLogin,
      );
    });
  });
}
