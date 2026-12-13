import 'package:flutter/material.dart';

class SqaureBoard extends StatelessWidget{
  int row;
  int col;
  bool isWhiteSquare; 

  SqaureBoard({
    required this.row,
    required this.col,
    required this.isWhiteSquare,

  });
 
  String getBoardPostion(int row,int col){
    return "${String.fromCharCode(65 + col)}${-row + 8}";
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      color: isWhiteSquare ? Colors.white : Colors.black,
      
    );
  }
}