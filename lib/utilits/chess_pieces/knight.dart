import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';

class Knight extends ChessPiece {
  Knight({
    required super.isWhite,
    required super.piecePath,
    required super.rowPos,
    required super.colPos,
  }) : super(
          pieceName: "knight",
          pieceValue: 3,
        );
}
