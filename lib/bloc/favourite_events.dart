
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc_practice/model/favouritemodel.dart';

abstract class FavouriteEvent extends Equatable{

  const FavouriteEvent();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class fetchlist extends FavouriteEvent{

}

class favouriteitem extends FavouriteEvent{
  final Favouritemodel item;
  favouriteitem({
   required this.item,
});
}
class selectfavouriteitem extends FavouriteEvent{
  final Favouritemodel item;
  selectfavouriteitem({
    required this.item,
  });
}
class unselectfavouriteitem extends FavouriteEvent{
  final Favouritemodel item;
  unselectfavouriteitem({
    required this.item,
  });
}

