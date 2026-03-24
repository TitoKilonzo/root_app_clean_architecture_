abstract interface class AuthService {
  Future<String> login(String email, String password);
  Future<void> logout();
  Future<bool> isSessionValid();
}

class AuthServiceImpl implements AuthService {
  @override
  Future<String> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return 'mock_access_token'; // TODO: replace with real auth
  }
  @override Future<void> logout() async {}
  @override Future<bool> isSessionValid() async => true;
}
