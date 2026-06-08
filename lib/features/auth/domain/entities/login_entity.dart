class LoginEntity {
  final String username;
  final String password;

  const LoginEntity({this.username = '', this.password = ''});

  LoginEntity copyWith({String? username, String? password}) => LoginEntity(
    username: username ?? this.username,
    password: password ?? this.password,
  );
}
