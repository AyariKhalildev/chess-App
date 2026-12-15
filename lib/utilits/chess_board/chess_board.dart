import 'package:chess_app/gameplay_services/gameplay_service.dart';
import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';
import 'package:chess_app/utilits/chess_pieces/pawn.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import '../sqaureBoard/sqaure_board.dart';
class ChessBoard extends StatefulWidget{
  @override
  State<ChessBoard> createState() => ChessBoardState();
}
class  ChessBoardState extends State<ChessBoard>{
  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.0,
      child: GridView.builder(
        padding: EdgeInsets.all(8),
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 8,
          childAspectRatio: 1,
        ), 
        itemCount: 64,
        itemBuilder: (context,index){
          final int row = index ~/ 8;
          final int col = index % 8;
          final bool isWhite = (row + col) % 2 == 0;
          
          dynamic piece = GameplayService.getDefaultPiece(row, col);
          
          SqaureBoard sqaure = SqaureBoard(row: row,col : col,isWhiteSquare: isWhite, piece : piece);
          return GestureDetector(
            onTap: () {
            
             print(sqaure.getBoardPostion(row, col));
            },
            child: sqaure,
          );
        },
      ),
    );
  }
}