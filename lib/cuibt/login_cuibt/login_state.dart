abstract class LoginState{}

class LoginStateLoading extends LoginState{}
class LoginStateSuccess extends LoginState{}
class LoginStateError extends LoginState{
  String message;
  LoginStateError({required this.message});
}