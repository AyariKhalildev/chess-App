import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';

class Rook extends ChessPiece {
  Rook({
    required super.isWhite,
    required super.rowPos,
    required super.colPos,
  }) : super(
          pieceName: "rook",
          piecePath: isWhite
              ? "assets/ChessAssets/chess_pieces/w_Rook.png"
              : "assets/ChessAssets/chess_pieces/b_Rook.png",
          pieceValue: 5,
        );
}
