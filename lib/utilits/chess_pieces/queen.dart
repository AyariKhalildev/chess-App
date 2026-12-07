import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';

class Queen extends ChessPiece {
  Queen({
    required super.isWhite,
    required super.piecePath,
    required super.rowPos,
    required super.colPos,
  }) : super(
          pieceName: "queen",
          pieceValue: 9,
        );
}
