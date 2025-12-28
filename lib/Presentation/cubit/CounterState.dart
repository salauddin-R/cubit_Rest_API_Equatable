import 'package:equatable/equatable.dart';
import '../../data/UserModel.dart';

abstract class CounterState extends Equatable{
  const CounterState();
}
class InitState extends CounterState{
  @override
  // TODO: implement props
  List<Object?> get props =>[];
}
class loadingState extends CounterState{
  @override
  // TODO: implement props
  List<Object?> get props =>[];
}
class DataLoadedState extends CounterState{
  List<UserModel> userData;
  DataLoadedState({required this.userData});
  @override
  // TODO: implement props
  List<Object?> get props => [userData];

}
class ErrorState extends CounterState{
  String message;
  ErrorState({required this.message});
  @override
  // TODO: implement props
  List<Object?> get props =>[message];

}