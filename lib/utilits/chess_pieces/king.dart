import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';

class King extends ChessPiece {
  King({
    required super.isWhite,
    required super.piecePath,
    required super.rowPos,
    required super.colPos,
  }) : super(
          pieceName: "king",
          pieceValue: 100,
        );
}
