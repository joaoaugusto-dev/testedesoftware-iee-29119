import 'package:auth_29119_app/core/ui/ui_event.dart';
import 'package:auth_29119_app/features/auth/data/repository/auth_repository_impl.dart';
import 'package:auth_29119_app/features/auth/data/service/fake_auth_service.dart';
import 'package:auth_29119_app/features/auth/model/user_model.dart';
import 'package:auth_29119_app/features/auth/viewmodel/login_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late FakeAuthService service;
  late AuthRepositoryImpl repository;
  late LoginViewModel viewmodel;

  setUp(() {
    service = FakeAuthService();
    repository = AuthRepositoryImpl(service);
    viewmodel = LoginViewModel(repository);
  });

  group("LoginViewModel - Testes de Unidade", () {
    test("TC06 - Login válido & TC09 — Navegação para Home", () async {
      //ARRANGE
      await repository.signUp(
        UserModel(
          name: "Marcelo",
          email: "marcelo@email.com",
          password: "123456",
        ),
      );

      //ACT
      await viewmodel.login(email: "marcelo@email.com", password: "123456");

      //ASSERT
      expect(
        viewmodel.authNavigationEvent,
        AuthNavigationEvent.goToHome,
      );

      expect(
        viewmodel.uiMessage?.message,
        isNull,
      );
    });

    test("TC07 — Login com campos vazios", () async {
      //ACT
      await viewmodel.login(email: "", password: "");

      //ASSERT
      expect(
        viewmodel.authNavigationEvent,
        AuthNavigationEvent.none,
      );

      expect(
        viewmodel.uiMessage?.message,
        "Preencha email e senha.",
      );
    });

    test("CT08 — Validar login inválido", () async {
      //ARRANGE
      await repository.signUp(
        UserModel(
          name: "Marcelo",
          email: "marcelo@email.com",
          password: "123456",
        ),
      );

      //ACT
      await viewmodel.login(
        email: "marcelo@email.com",
        password: "senhaerrada",
      );

      //ASSERT
      expect(
        viewmodel.authNavigationEvent,
        AuthNavigationEvent.none,
      );

      expect(
        viewmodel.uiMessage?.message,
        "E-mail ou senha invalidos",
      );
    });
  });
}
