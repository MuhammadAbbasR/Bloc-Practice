
import 'package:equatable/equatable.dart';

class InseState extends Equatable{

  List<String> listtask;

  InseState({
    this.listtask= const[],
});

  InseState copyWith({List<String>? task}){
    return InseState(
      listtask: task?? this.listtask,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [listtask];

}