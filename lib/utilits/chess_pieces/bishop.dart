import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';

class Bishop extends ChessPiece {
  Bishop({
    required super.isWhite,
    required super.piecePath,
    required super.rowPos,
    required super.colPos,
  }) : super(
          pieceName: "bishop",
          pieceValue: 3,
        );
}
