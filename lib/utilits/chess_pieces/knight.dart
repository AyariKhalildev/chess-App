import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';

class Knight extends ChessPiece {
  Knight({
    required super.isWhite,
    required super.rowPos,
    required super.colPos,
  }) : super(
          pieceName: "knight",
          piecePath: isWhite
              ? "assets/ChessAssets/chess_pieces/w_Knight.png"
              : "assets/ChessAssets/chess_pieces/b_Knight.png",
          pieceValue: 3,
        );
}
