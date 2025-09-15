

import 'package:e_commerce/cuibt/regeister_cuibt/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api/Api_Manager.dart';
import '../../model/request/register_model_request.dart';

class RegisterViewModel extends Cubit<RegisterState>{

  RegisterViewModel():super(RegisterStateLoading());

  void register({required RegisterModelRequest registerModelRequest})async{
    try{
      emit(RegisterStateLoading());
      var response= await ApiManager.register(  registerModel: registerModelRequest  );
      if(response!.message != "success"){
        emit(RegisterStateError(message: response.message.toString(), ));
        return;
      } if(response.message == "success"){
        emit( RegisterStateSuccess());
        return;
      }

    }catch(e){
      emit(RegisterStateError(message: e.toString()));
    }
  }

}