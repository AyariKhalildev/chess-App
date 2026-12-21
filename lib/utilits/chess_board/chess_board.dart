import 'package:chess_app/gameplay_services/gameplay_service.dart';
import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';
import 'package:chess_app/utilits/chess_pieces/pawn.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import '../sqaureBoard/sqaure_board.dart';
class ChessBoard extends StatefulWidget{
  bool isGameRunning;

  final ValueChanged<bool> changeTurn; 
  ChessBoard({required this.isGameRunning,required this.changeTurn});
  @override
  State<ChessBoard> createState() => ChessBoardState();
}
class  ChessBoardState extends State<ChessBoard>{
  ChessPiece? selectedPiece = null;
  bool isWhiteTurn = true;
   final List<dynamic> _board = List.generate(
    8,
    (row) => List.generate(
        8, 
        (col) =>  GameplayService.getDefaultPiece(row, col)
      ));
  void changePosition(int row,int col){
      print("the row : $row the col $col");
      setState(() {
        
        if(selectedPiece == null) {
          setState(() {
            
            selectedPiece = _board[row][col].isWhite == isWhiteTurn ?  _board[row][col] : null;
            
          });
          
          
          print("selected a piece"); 
        
        } else{
          if(_board[row][col] != null && selectedPiece!.isWhite == _board[row][col]!.isWhite){
            setState(() {
              selectedPiece = _board[row][col];
              isWhiteTurn = !isWhiteTurn; 
            });
            
            print("modifed the selected piece");
          }
          else{
            print("the moved piece position ${selectedPiece!.rowPos} ${selectedPiece!.colPos}");
            int prevRow = selectedPiece!.rowPos;
            int prevCol = selectedPiece!.colPos;
            setState(() {
              _board[row][col] = selectedPiece; 
              _board[row][col].rowPos = row;
              _board[row][col].colPos = col;
              _board[prevRow][prevCol] = null;
              selectedPiece = null;
              isWhiteTurn = !isWhiteTurn;
              widget.changeTurn(isWhiteTurn); 
            });
            
          }
      }});
    
  }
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
          
          dynamic piece = _board[row][col]; /*GameplayService.getDefaultPiece(row, col)*/
          
          SqaureBoard sqaure = SqaureBoard(row: row,col : col,isWhiteSquare: isWhite, piece : piece);
          return GestureDetector(
            onTap: () {
              if(widget.isGameRunning)
              changePosition(row, col);
              else print("the game is paused");
             print(GameplayService.getBoardPostion(row, col));
            },
            child: sqaure,
          );
        },
      ),
    );
  }
}