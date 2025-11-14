class Usuario {
  int? _codigo;
  String? _login;
  String? _email;
  String? _senha;


  Usuario({int? codigo, String? login, String? email, String? senha}) {
    _codigo = codigo;
    _login = login;
    _email = email;
    _senha = senha;
  }

  int? get codigo => _codigo;
  String? get email => _email;
  String? get login => _login;
  String? get senha => _senha;

  set codigo(int? codigo) => _codigo = codigo;
  set login(String? login) => _login = login;
  set email(String? email) => _email = email;
  set senha(String? senha) => _senha = senha;
}