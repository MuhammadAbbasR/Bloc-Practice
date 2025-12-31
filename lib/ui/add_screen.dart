
import 'dart:js_interop';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_practice/inse_bloc/inse_bloc.dart';
import 'package:flutter_bloc_practice/inse_bloc/inse_event.dart';

import '../inse_bloc/inse_state.dart';


class ToDoScreen extends StatefulWidget {
  const ToDoScreen({Key? key}) : super(key: key);

  @override
  State<ToDoScreen> createState() => _ToDoScreenState();
}

class _ToDoScreenState extends State<ToDoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App'),
      ),
      body:BlocBuilder<InseBloc,InseState>(
        builder: (context,state){
          return ListView.builder(
              itemCount: state.listtask.length,
              itemBuilder: (context,index){
                if(state.listtask.isEmpty){
                  return Center(child: Text("No item found"));
                }
                else {
                  return ListTile(
                    title: Text(state.listtask[index].toString()),
                    trailing: IconButton(

                      icon:Icon(Icons.delete),
                      onPressed: () {
                        context.read<InseBloc>().add(removeevent(index: index));

                      },
                    ),
                  );
                }

          }
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: ()  {
          for(int i = 0 ; i < 10 ; i++ ){
          context.read<InseBloc>().add(addevent(task: "Task $i"));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}