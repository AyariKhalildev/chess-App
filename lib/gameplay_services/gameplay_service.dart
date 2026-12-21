

import 'package:chess_app/utilits/chess_pieces/bishop.dart';
import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';
import 'package:chess_app/utilits/chess_pieces/king.dart';
import 'package:chess_app/utilits/chess_pieces/knight.dart';
import 'package:chess_app/utilits/chess_pieces/pawn.dart';
import 'package:chess_app/utilits/chess_pieces/queen.dart';
import 'package:chess_app/utilits/chess_pieces/rook.dart';
import 'dart:collection'; 
class  GameplayService {
  
   static dynamic  getDefaultPiece(int row, int col){
    if(row == 1 || row == 6){
      return Pawn(isWhite: row == 6 , rowPos: row, colPos: col);
    }
    if((col == 0 || col == 7) && (row == 0 || row == 7)){
      return Rook(isWhite: row == 7 ,rowPos: row,colPos: col);
    }
    if((col == 1 || col == 6) && (row == 0 || row == 7)){
      return Knight(isWhite: row == 7, rowPos: row, colPos: col);
    }
    if((col == 2 || col == 5) && (row == 0 || row == 7)){
      return Bishop(isWhite: row == 7, rowPos: row, colPos: col);
    }
    if(col == 3 && (row == 0 || row == 7)){
      return Queen(isWhite: row == 7 , rowPos: row, colPos: col); 
    }
    if(col == 4 && (row == 0 || row == 7)){
      return King(isWhite: row == 7, rowPos: row, colPos: col);
    }
  }
  static String getBoardPostion(int row,int col){
    return "${String.fromCharCode(65 + col)}${-row + 8}";
  }
  static bool checkIfIsValidMove(ChessPiece piece ,int row, int col,List<dynamic> board){

    HashSet<(int,int)> set = HashSet<(int,int)>();
    if(piece is Pawn){
      print("the piece is pawn");
      int direction = piece.isWhite ? -1 : 1;
      print(piece.rowPos);
      if(piece.colPos != 7 && board[piece.rowPos + direction][piece.colPos + 1] != null && board[piece.rowPos + direction][piece.colPos + 1]!.isWhite != piece.isWhite){
        set.add((piece.rowPos + direction,piece.colPos + 1));
      }
      if( piece.colPos != 0 && board[piece.rowPos + direction][piece.colPos - 1] != null && board[piece.rowPos + direction][piece.colPos - 1]!.isWhite != piece.isWhite){
        set.add((piece.rowPos + direction,piece.colPos - 1));
      }
      if(piece.rowPos == 1 || piece.rowPos == 6){
        set.addAll([(piece.rowPos + direction ,piece.colPos),(piece.rowPos + direction * 2,piece.colPos)]);
      }
      else if(board[piece.rowPos + direction][piece.colPos] == null){
        set.add((piece.rowPos + direction,piece.colPos));
      }
    }
    print(set); 
    return set.contains((row,col));
  }
}