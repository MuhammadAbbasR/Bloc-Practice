  import 'package:equatable/equatable.dart';

class Favouritemodel extends Equatable{
  Favouritemodel({required this.id,required this.value, this.isdeleting=false, this.isFavourite=false});

  final String id;
  final String value;
  final bool isdeleting;
  final bool isFavourite;

  Favouritemodel copyWith({String? id,String? value,bool? isdeleting,bool? isFavourite}){
    return Favouritemodel(
        id: id??this.id,
        value: value??this.value,
        isdeleting: isdeleting ?? this.isdeleting,
        isFavourite: isFavourite ?? this.isFavourite
    );
}

  @override
  // TODO: implement props
  List<Object?> get props => [id,value,isdeleting,isFavourite];
}