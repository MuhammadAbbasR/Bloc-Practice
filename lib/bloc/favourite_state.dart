
import 'package:equatable/equatable.dart';

import '../model/favouritemodel.dart';

enum ListStatus{loading,success,failure}
class FavouriteState extends Equatable{

  final List<Favouritemodel> favouriteitemlist;
  final List<Favouritemodel> favouriteitemBox;
  final ListStatus status;

  FavouriteState({
     this.favouriteitemlist =const [],
    this.favouriteitemBox= const[],
    this.status=ListStatus.loading});

  FavouriteState copyWith({List<Favouritemodel>? favouriteitem,List<Favouritemodel>? favouriteitemBox, ListStatus? liststatus}){
    return FavouriteState(
    favouriteitemlist: favouriteitem ?? this.favouriteitemlist,
     favouriteitemBox: favouriteitemBox ?? this.favouriteitemBox,
     status: liststatus?? this.status
    );
}

  @override
  // TODO: implement props
  List<Object?> get props => [favouriteitemlist,favouriteitemBox,status];

}