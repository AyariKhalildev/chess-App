import 'package:chess_app/main.dart';
import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';
import 'package:flutter/material.dart';
import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';
class SqaureBoard extends StatelessWidget{
  int row;
  int col;
  bool isWhiteSquare; 
  ChessPiece? piece;
  SqaureBoard({
    required this.row,
    required this.col,
    required this.isWhiteSquare,
    required this.piece

  });
  
  String getBoardPostion(int row,int col){
    return "${String.fromCharCode(65 + col)}${-row + 8}";
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      color: isWhiteSquare ? Colors.white : Colors.black,
      child: piece != null ? Image.asset(piece!.piecePath) : null ,
      
    );
  }
}