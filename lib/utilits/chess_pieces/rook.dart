import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';

class Rook extends ChessPiece {
  Rook({
    required super.isWhite,
    required super.piecePath,
    required super.rowPos,
    required super.colPos,
  }) : super(
          pieceName: "rook",
          pieceValue: 5,
        );
}
