import 'package:bloc/bloc.dart';
import 'package:e_commerce/api/end_point.dart';
import 'package:e_commerce/api/Api_Manager.dart';
import 'package:e_commerce/cuibt/login_cuibt/login_state.dart';
import 'package:e_commerce/model/request/login_model_request.dart';

class LoginViewModel extends Cubit<LoginState>{

  LoginViewModel():super(LoginStateLoading());
  void login({required LoginModelRequest loginRequest })async{
    try{
      emit(LoginStateLoading());
      var response= await ApiManager.logIn(loginRequest: loginRequest);
      if(response!.message != "success"){
        emit(LoginStateError(message: response.message.toString(), ));
        return;
      } if(response.message == "success"){
        emit( LoginStateSuccess());
        return;
      }

    }catch(e){
      emit(LoginStateError(message: e.toString()));
    }
  }

}