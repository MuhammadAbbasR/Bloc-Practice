

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc_practice/model/favouritemodel.dart';

class FavouriteRepository{

  Future<List<Favouritemodel>> fetchItem() async{
    await Future.delayed(const Duration(seconds: 3));
    return List.of(_generatelist(10));
  }

  List<Favouritemodel> _generatelist(int lenght){
    return List.generate(lenght,(index)=> Favouritemodel(id: index.toString(), value: 'Item $index'));
  }

}