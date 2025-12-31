

import 'package:equatable/equatable.dart';

abstract class InseEvent extends Equatable{

  InseEvent();

}

class addevent extends InseEvent{

  String task;
  addevent({
    required this.task
});
  @override
  // TODO: implement props
  List<Object?> get props => [task];

}

class removeevent extends InseEvent{
  final int index;

  removeevent({
    required this.index
});

  @override

  List<Object?> get props => [index];


}