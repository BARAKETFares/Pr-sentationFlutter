class AuthRepository {
  Future<String> login({
    required String email,
    required String password,
  }) async {

    await Future.delayed(const Duration(seconds: 2));
    if (email == 'test@test.com' && password == '123456') {
      return email; // Succès : on retourne l'email
    }

    // Échec : on lance une exception avec un message clair
    throw Exception('Email ou mot de passe incorrect.');
  }
}
