import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_arch/domain/usecases/login_usecase.dart';
import 'package:flutter_clean_arch/presentation/login/login_bloc/login_event.dart';
import 'package:flutter_clean_arch/presentation/login/login_bloc/login_state.dart';

class LoginBloc extends Bloc<Loginevent, LoginState>{
  final LoginUseCase logUseCase;

  LoginBloc(this.logUseCase) : super(LoginInitial()){
    on<LoginPressed>((event, emit) async{
      emit(LoginLoading());
      try{
        final user = await logUseCase(event.email, event.password);
        emit(LoginSuccess(user));
      } catch(e){
        emit(LoginError(e.toString()));
      }
    });
  }
}