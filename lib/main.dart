import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'Presentation/Screen/HomePage.dart';
import 'Presentation/cubit/CounterCubit.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers:[
      BlocProvider(create:(context)=>CounterCubit())
    ], child:MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    ));
  }
}
