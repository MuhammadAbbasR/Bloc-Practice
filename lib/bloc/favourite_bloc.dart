
import 'dart:js_interop';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_practice/bloc/favourite_events.dart';
import 'package:flutter_bloc_practice/bloc/favourite_state.dart';

import '../model/favouritemodel.dart';
import '../repository/favourite_repositort.dart';

class FavouriteBloc extends Bloc<FavouriteEvent,FavouriteState>{

  List<Favouritemodel> favouritelist=[];
  List<Favouritemodel> favouriteBox=[];
  FavouriteRepository favouriteRepository;

   FavouriteBloc(this.favouriteRepository):super(FavouriteState()){
    on<fetchlist>(_getfetchlist);
    on<favouriteitem>(_addfavourite);
    on<selectfavouriteitem>(_selectfavourite);
    on<unselectfavouriteitem>(_unselectfavourite);
  }


  void _getfetchlist(fetchlist event,Emitter<FavouriteState> emit) async{
     favouritelist=await favouriteRepository.fetchItem();
     emit(state.copyWith(favouriteitem: List.from(favouritelist) , liststatus: ListStatus.success ));

  }
  void _addfavourite(favouriteitem event,Emitter<FavouriteState> emit) async{

     final index=favouritelist.indexWhere((element)=>element.id == event.item.id );
     favouritelist[index]=event.item;
    emit(state.copyWith(favouriteitem: List.from(favouritelist) , liststatus: ListStatus.success ));

  }

  void _selectfavourite(selectfavouriteitem event,Emitter<FavouriteState> emit) async{

    favouriteBox.add(event.item);
    emit(state.copyWith( favouriteitemBox: List.from(favouriteBox) , liststatus: ListStatus.success ));

  }

  void _unselectfavourite(unselectfavouriteitem event,Emitter<FavouriteState> emit) async{

    favouriteBox.remove(event.item);
    emit(state.copyWith( favouriteitemBox: List.from(favouriteBox) , liststatus: ListStatus.success ));

  }



}

