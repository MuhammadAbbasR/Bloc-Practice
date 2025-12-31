import 'dart:js_interop';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_practice/bloc/favourite_bloc.dart';
import 'package:flutter_bloc_practice/bloc/favourite_state.dart';
import 'package:flutter_bloc_practice/model/favouritemodel.dart';

import '../bloc/favourite_events.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<FavouriteBloc>().add(fetchlist());

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Favourite App"),
      ),
      body: BlocBuilder<FavouriteBloc,FavouriteState>(
        builder: (context,state){

          switch(state.status){
            case ListStatus.loading:
              return CircularProgressIndicator();
            case ListStatus.failure:
              return Text("Failed to load");
            case ListStatus.success:
              return   ListView.builder(
                  itemCount: state.favouriteitemlist.length,
                  itemBuilder: (context,index){
                    final item=state.favouriteitemlist[index];
                    return Card(
                      child: ListTile(
                        leading: Checkbox(
                          value: state.favouriteitemBox.contains(item) ? true : false,onChanged: (value){
                            if(value!){
                              context.read<FavouriteBloc>().add(selectfavouriteitem(item: item));
                            }
                            else{
                              context.read<FavouriteBloc>().add(unselectfavouriteitem(item: item));
                            }
                        },
                        ),
                        title: Text(item.value.toString()),
                        trailing: IconButton(
                          onPressed: (){
                            Favouritemodel itemmodel=Favouritemodel(id: item.id, value: item.value,
                            isFavourite: item.isFavourite ? false : true);
                            context.read<FavouriteBloc>().add(favouriteitem(item: itemmodel));
                          },
                          icon: Icon(item.isFavourite ?  Icons.favorite : Icons.favorite_border_outlined),
                        ),
                      ),
                    );

                  }
              );
          }

        },
      ),
    );
  }
}
