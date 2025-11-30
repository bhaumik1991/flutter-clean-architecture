class Loginevent{}

class LoginPressed extends Loginevent{
  final String email;
  final String password;
  LoginPressed(this.email, this.password);
}