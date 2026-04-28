import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/auth_repository.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {

  final AuthRepository _authRepository;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();


  bool _isPasswordVisible = false;

  LoginCubit({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(LoginInitial());

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }


  Future<void> login({
    required String email,
    required String password,
  }) async {


    if (email.isEmpty || password.isEmpty) {
      emit(const LoginError('Veuillez remplir tous les champs.'));
      return; 
    }

    if (!email.contains('@')) {
      emit(const LoginError('Adresse email invalide.'));
      return;
    }

    if (password.length < 6) {
      emit(const LoginError('Le mot de passe doit contenir au moins 6 caractères.'));
      return;
    }

    emit(LoginLoading());

    try {
      final loggedEmail = await _authRepository.login(
        email: email,
        password: password,
      );


      emit(LoginSuccess(loggedEmail));

    } catch (e) {
     
      emit(LoginError(e.toString().replaceAll('Exception: ', '')));
    }
  }



  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    emit(LoginPasswordVisibilityChanged(isVisible: _isPasswordVisible));
  }
}
