import 'package:equatable/equatable.dart';

class Position extends Equatable {
  final int x; // posicion en la columna
  final int y; // posicion en la fila

  const Position({
    required this.x, 
    required this.y
    });


  @override
  List<Object?> get props => [x,y];
  
}