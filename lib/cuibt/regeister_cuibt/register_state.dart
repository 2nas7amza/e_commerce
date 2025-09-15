abstract class RegisterState{}

class RegisterStateLoading extends RegisterState{}
class RegisterStateSuccess extends RegisterState{}
class RegisterStateError extends RegisterState{
  String message;
  RegisterStateError({required this.message});
}