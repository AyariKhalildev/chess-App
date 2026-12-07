import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';

class Pawn extends ChessPiece{
  Pawn({
    required super.isWhite,
    required super.piecePath,
    required super.rowPos,
    required super.colPos}) : super(
      pieceName : "pawn",
      pieceValue : 1,
    );
}