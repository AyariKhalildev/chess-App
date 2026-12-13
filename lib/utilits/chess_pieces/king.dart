import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';

class King extends ChessPiece {
  King({
    required super.isWhite,
    required super.rowPos,
    required super.colPos,
  }) : super(
          pieceName: "king",
          piecePath: isWhite
              ? "assets/ChessAssets/chess_pieces/w_King.png"
              : "assets/ChessAssets/chess_pieces/b_King.png",
          pieceValue: 100,
        );
}
