class categoria{
  int? _codigo;
  String? _nome;

  categoria({int? codigo, String? nome}){
    _codigo = codigo;
    _nome = nome;
  }
  int? get codigo => _codigo;
  String? get nome => _nome;

  set codigo(int? codigo) => codigo;
  set nome(String? nome) => nome;
}