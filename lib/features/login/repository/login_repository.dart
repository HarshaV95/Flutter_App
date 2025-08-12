class LoginRepository {
  Future<bool> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Normalize input by trimming spaces
    final trimmedEmail = email.trim();
    final trimmedPassword = password.trim();

    // Simple check (replace with API call in real app)
    return trimmedEmail == "test@test.com" && trimmedPassword == "test@AB1234";
  }
}
