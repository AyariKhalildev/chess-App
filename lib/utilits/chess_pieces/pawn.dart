import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';

class Pawn extends ChessPiece{
  Pawn({
    required super.isWhite,
    required super.rowPos,
    required super.colPos}) : super(
      pieceName : "pawn",
      piecePath: isWhite
          ? "assets/ChessAssets/chess_pieces/w_Pawn.png"
          : "assets/ChessAssets/chess_pieces/b_Pawn.png",
      pieceValue : 1,
    );
}
