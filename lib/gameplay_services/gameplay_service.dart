

import 'dart:math';

import 'package:chess_app/utilits/chess_pieces/bishop.dart';
import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';
import 'package:chess_app/utilits/chess_pieces/king.dart';
import 'package:chess_app/utilits/chess_pieces/knight.dart';
import 'package:chess_app/utilits/chess_pieces/pawn.dart';
import 'package:chess_app/utilits/chess_pieces/queen.dart';
import 'package:chess_app/utilits/chess_pieces/rook.dart';
import 'dart:collection';

import 'package:flutter/widgets.dart'; 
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
  static HashSet<(int,int)> checkIfIsValidMove(ChessPiece piece ,List<dynamic> board){

    HashSet<(int,int)> moves = HashSet<(int,int)>();
    if(piece is Pawn){
      print("the piece is pawn");
      int direction = piece.isWhite ? -1 : 1;
      print(piece.rowPos);
      if(piece.colPos != 7 && board[piece.rowPos + direction][piece.colPos + 1] != null && board[piece.rowPos + direction][piece.colPos + 1]!.isWhite != piece.isWhite){
        moves.add((piece.rowPos + direction,piece.colPos + 1));
      }
      if( piece.colPos != 0 && board[piece.rowPos + direction][piece.colPos - 1] != null && board[piece.rowPos + direction][piece.colPos - 1]!.isWhite != piece.isWhite){
        moves.add((piece.rowPos + direction,piece.colPos - 1));
      }
      if(piece.rowPos == 1 || piece.rowPos == 6){
        moves.addAll([(piece.rowPos + direction ,piece.colPos),(piece.rowPos + direction * 2,piece.colPos)]);
      }
      else if(board[piece.rowPos + direction][piece.colPos] == null){
        moves.add((piece.rowPos + direction,piece.colPos));
      }
    }
    else if(piece is Knight){
      if(board[piece.rowPos + 2][piece.colPos + 1] == null || board[piece.rowPos + 2][piece.colPos + 1]!.isWhite!= piece.isWhite){
        moves.add((piece.rowPos + 2,piece.colPos + 1));
      }
      if(board[piece.rowPos - 2][piece.colPos + 1] == null || board[piece.rowPos - 2][piece.colPos + 1]!.isWhite!= piece.isWhite){
        moves.add((piece.rowPos - 2,piece.colPos + 1));
      }
      if(board[piece.rowPos + 2][piece.colPos - 1] == null || board[piece.rowPos + 2][piece.colPos - 1]!.isWhite!= piece.isWhite){
        moves.add((piece.rowPos + 2,piece.colPos - 1));
      }
      if(board[piece.rowPos - 2][piece.colPos - 1] == null || board[piece.rowPos + 2][piece.colPos - 1]!.isWhite!= piece.isWhite){
        moves.add((piece.rowPos - 2,piece.colPos - 1)); 
      }
      // djf
      if(board[piece.rowPos + 1][piece.colPos + 2] == null || board[piece.rowPos + 1][piece.colPos + 2]!.isWhite!= piece.isWhite){
        moves.add((piece.rowPos + 2,piece.colPos + 1));
      }
      if(board[piece.rowPos + 1][piece.colPos - 2] == null || board[piece.rowPos + 1][piece.colPos - 2]!.isWhite!= piece.isWhite){
        moves.add((piece.rowPos + 1,piece.colPos - 2));
      }
      if(board[piece.rowPos -  1][piece.colPos + 2] == null || board[piece.rowPos - 1][piece.colPos + 2]!.isWhite!= piece.isWhite){
        moves.add((piece.rowPos - 1,piece.colPos + 2));
      }
      if(board[piece.rowPos - 1][piece.colPos - 2] == null || board[piece.rowPos - 1][piece.colPos - 2]!.isWhite!= piece.isWhite){
        moves.add((piece.rowPos - 1,piece.colPos - 2)); 
      }
    }
    else if(piece is Bishop){
      int principalDiagonal = 1;
      print("bishop");
      while (piece.rowPos - principalDiagonal >= 0 && piece.colPos - principalDiagonal >= 0){
        if(board[piece.rowPos - principalDiagonal][piece.colPos - principalDiagonal] == null){
          moves.add((piece.rowPos - principalDiagonal,piece.colPos - principalDiagonal));
        }
        else if(board[piece.rowPos - principalDiagonal][piece.colPos - principalDiagonal]!.isWhite != piece.isWhite){
          moves.add((piece.rowPos - principalDiagonal,piece.colPos - principalDiagonal));
          break;
        }
        else{
          break;
        }
        principalDiagonal++;
      }
      principalDiagonal = 1;
      while(piece.rowPos + principalDiagonal <= 7 && piece.colPos + principalDiagonal <= 7){
        if(board[piece.rowPos + principalDiagonal][piece.colPos + principalDiagonal] == null){
          moves.add((piece.rowPos + principalDiagonal,piece.colPos + principalDiagonal));
        }
        else if(board[piece.rowPos + principalDiagonal][piece.colPos + principalDiagonal]!.isWhite != piece.isWhite){
          moves.add((piece.rowPos + principalDiagonal,piece.colPos + principalDiagonal));
          break;
        }
        else{
          break;
        }
        principalDiagonal++;
      }
      int secondaryDiagonal = 1;
      while(piece.rowPos - secondaryDiagonal >= 0 && piece.colPos + secondaryDiagonal <= 7){
        if(board[piece.rowPos - secondaryDiagonal][piece.colPos + secondaryDiagonal] == null){
          moves.add((piece.rowPos - secondaryDiagonal,piece.colPos + secondaryDiagonal));
        }
        else if(board[piece.rowPos - secondaryDiagonal][piece.colPos + secondaryDiagonal]!.isWhite != piece.isWhite){
          moves.add((piece.rowPos - secondaryDiagonal,piece.colPos + secondaryDiagonal));
          break;
        }
        else{
          break;
        }
        secondaryDiagonal++;
      }
      secondaryDiagonal = 1;
      while(piece.rowPos + secondaryDiagonal <= 7 && piece.colPos - secondaryDiagonal >= 0){
        if(board[piece.rowPos + secondaryDiagonal][piece.colPos - secondaryDiagonal] == null){
          moves.add((piece.rowPos + secondaryDiagonal,piece.colPos - secondaryDiagonal));
        }
        else if( board[piece.rowPos + secondaryDiagonal][piece.colPos - secondaryDiagonal]!.isWhite != piece.isWhite){
          moves.add((piece.rowPos + secondaryDiagonal,piece.colPos - secondaryDiagonal));
          break;

        }
        else{
          break;
        }
        secondaryDiagonal++;
      }
    }
    else if(piece is Rook){
      //check available position in the same row 
      int colLeft = piece.colPos - 1;
      int colRight = piece.colPos +  1;
      while(colLeft >= 0  && colRight <= 7){
        if(colLeft >= 0 && board[piece.rowPos][colLeft] == null){
          moves.add((piece.rowPos,colLeft));
          colLeft--;
        }
        else{
          break;
        }
        if(colRight <= 7 && board[piece.rowPos][colRight] == null){
          moves.add((piece.rowPos,colRight));
          colRight++;
        }
        else{
          break;
        }
      }
      while(colLeft >= 0 && board[piece.rowPos][colLeft] == null){
        moves.add((piece.rowPos,colLeft));
        colLeft--;
      }
      while(colRight <= 7 && board[piece.rowPos][colRight] == null){
        moves.add((piece.rowPos,colRight));
        colRight++;
      }
      
      //check available positions of the same column
      int rowDown = piece.rowPos - 1;
      int rowUp = piece.rowPos +  1;
      while(rowDown >= 0  && rowUp <= 7){
        if( rowDown >= 0 && board[rowDown][piece.colPos] == null){
          moves.add((rowDown,piece.colPos));
          rowDown--;
        }
        else{
          break;
        }
        if(rowUp <= 7 && board[rowUp][piece.colPos] == null){
          moves.add((rowUp,piece.colPos));
          rowUp++;
        }
        else{
          break;
        }
      }
      while(rowDown >= 0 && board[rowDown][piece.colPos] == null){
        moves.add((rowDown,piece.colPos));
        rowDown--;
      }
      while(rowUp <= 7 && board[rowUp][piece.colPos] == null){
        moves.add((rowUp,piece.colPos));
        rowUp++;
      }
      
      
    }
    print(moves); 
    return moves;
  }
}