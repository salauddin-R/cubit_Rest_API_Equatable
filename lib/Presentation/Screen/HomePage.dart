import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/CounterCubit.dart';
import '../cubit/CounterState.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Data List"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: BlocBuilder<CounterCubit,CounterState>(builder:(context,state){
          if(state is loadingState){
            return Center(child: CircularProgressIndicator(),);
          }
          else if(state is ErrorState){
            return Center(child: Text("There is no Data"),);
          }
          else if(state is DataLoadedState){
            return ListView.builder(
                itemCount: state.userData.length,
                itemBuilder:(context,index){
               var data=state.userData[index];
            return ListTile(
              title: Text("${data.name}"),
              subtitle: Text("${data.address!.street},${data.address!.city},${data.address!.geo!.lat}"),
            );
          });
          }
          else{
            return Text("Some Thing is rong");
          }
        }
      ),
    );
  }
}
