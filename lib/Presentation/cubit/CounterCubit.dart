import 'package:counter_with_cubit/Presentation/cubit/CounterState.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/apiClient.dart';
import '../../data/UserModel.dart';

class CounterCubit extends Cubit<CounterState>{
  CounterCubit():super(InitState()){
    callData();
  }
  callData()async{
   try{
     emit(loadingState());
     List<UserModel> userData=await apiClient();
     print("userdata : $userData");
     emit(DataLoadedState(userData: userData));
   }
   catch(e){
     print("data catch failed");
     emit(ErrorState(message:e.toString()));
   }
  }
}