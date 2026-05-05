import 'package:exercicio3/autentica.dart';

class Utilizador implements Autentica {
  String nome = 'admin';
  String senha = 'abcd';

  bool autenticar(String utilizador, String senha) {
    if(utilizador == nome && senha == this.senha) {
      return true;
    }
    return false;
  }
}