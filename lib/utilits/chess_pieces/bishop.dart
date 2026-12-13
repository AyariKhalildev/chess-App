import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';

class Bishop extends ChessPiece {
  Bishop({
    required super.isWhite,
    required super.rowPos,
    required super.colPos,
  }) : super(
          pieceName: "bishop",
          piecePath: isWhite
              ? "assets/ChessAssets/chess_pieces/w_Bishop.png"
              : "assets/ChessAssets/chess_pieces/b_Bishop.png",
          pieceValue: 3,
        );
}
