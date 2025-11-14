import 'package:projetosenaiprova/db/database_helper.dart';
import 'package:projetosenaiprova/usuario.dart';

class UserDAO{
  static Usuario userLogado = Usuario();

  static Future<bool> autenticar (String login, String senha)async{
    final db = await DatabaseHelper.getDatabase();

    final result = await db.query('usuario',
    where:'nome = ? and senha = ?',
    whereArgs: [login,senha]);
    userLogado.codigo = result.first['id'] as int;
    userLogado.login = result.first['nome'] as String;
    userLogado.senha = result.first['senha'] as String;
    return result.isNotEmpty;
  }
}