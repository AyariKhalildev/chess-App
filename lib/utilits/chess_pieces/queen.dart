import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';

class Queen extends ChessPiece {
  Queen({
    required super.isWhite,
    required super.rowPos,
    required super.colPos,
  }) : super(
          pieceName: "queen",
          piecePath: isWhite
              ? "assets/ChessAssets/chess_pieces/w_Queen.png"
              : "assets/ChessAssets/chess_pieces/b_Queen.png",
          pieceValue: 9,
        );
}
