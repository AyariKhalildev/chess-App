import 'package:chess_app/utilits/chess_pieces/bishop.dart';
import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';
import 'package:chess_app/utilits/chess_pieces/king.dart';
import 'package:chess_app/utilits/chess_pieces/knight.dart';
import 'package:chess_app/utilits/chess_pieces/pawn.dart';
import 'package:chess_app/utilits/chess_pieces/queen.dart';
import 'package:chess_app/utilits/chess_pieces/rook.dart';

class  GameplayService {
  
   static dynamic  getDefaultPosition(int row, int col){
    if(row == 1 || row == 6){
      return Pawn(isWhite: row == 1 , rowPos: row, colPos: col);
    }
    if((col == 0 || col == 7) && (row == 0 || row == 7)){
      return Rook(isWhite: row == 0 ,rowPos: row,colPos: col);
    }
    if((col == 1 || col == 6) && (row == 0 || row == 7)){
      return Knight(isWhite: row == 0, rowPos: row, colPos: col);
    }
    if((col == 2 || col == 5) && (row == 0 || row == 7)){
      return Bishop(isWhite: row == 0, rowPos: row, colPos: col);
    }
    if(col == 3 && (row == 0 || row == 7)){
      return Queen(isWhite: row == 0 , rowPos: row, colPos: col); 
    }
    if(col == 4 && (row == 0 || row == 7)){
      return King(isWhite: row == 0, rowPos: row, colPos: col);
    }
  }
}