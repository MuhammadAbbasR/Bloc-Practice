
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_practice/inse_bloc/inse_event.dart';
import 'package:flutter_bloc_practice/inse_bloc/inse_state.dart';

class InseBloc extends Bloc<InseEvent,InseState>{

  final List<String> todos = [];

  InseBloc():super(InseState()){

    on<addevent>(getadd);
    on<removeevent>(getremove);

  }

  void getadd(addevent event,Emitter<InseState> emit){
    todos.add(event.task);
      emit(state.copyWith(task: List.from(todos)));
  }

  void getremove(removeevent event,Emitter<InseState> emit){
    int index=event.index;
    todos.removeAt(index);
    emit(state.copyWith(task: List.from(todos)));
  }

}