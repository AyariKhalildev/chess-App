import 'dart:async';
import 'dart:ffi';


import 'package:audioplayers/audioplayers.dart';
import 'package:chess_app/gameplay_services/gameplay_service.dart';
import 'package:chess_app/utilits/chessTimer/chess_timer.dart';
import 'package:chess_app/utilits/chess_board/chess_board.dart';
import 'package:chess_app/utilits/chess_pieces/chess_piece.dart';
import 'package:flutter/material.dart';

class GamePlayScreen extends StatefulWidget{
  @override
  State<GamePlayScreen> createState() => GamePlayScreenState();
}
class GamePlayScreenState extends State<GamePlayScreen>{
  ChessTimer Player1Timer = ChessTimer(minutesLeft: 2,secondsLeft: 0);
  ChessTimer Player2Timer = ChessTimer(minutesLeft: 2, secondsLeft: 0);
  bool isGameStarted = false;
  bool isWhiteTurn = true;
  ChessPiece? selectedPiece;
  bool isGamePaused = false; 
  AudioPlayer audioPlayer = AudioPlayer();
  
  
    void TimerCountdown(){
      if(!isGameStarted){
        setState(() {
          isGameStarted = true;
        });
      }
      Timer.periodic(Duration(seconds: 1), (time) async {
          if(!isGamePaused){
           print("current turn is ${isWhiteTurn ?  "white" : "black"}");
            if(Player1Timer.secondsLeft != 0 || Player1Timer.minutesLeft != 0){
              if((Player1Timer.minutesLeft == 1 && Player1Timer.secondsLeft == 0) || (Player2Timer.minutesLeft == 1 && Player2Timer.secondsLeft == 0) ){
                await audioPlayer.play(AssetSource("soundEffects/timerSoundEffect.mp3"));
              }
              setState(() {
                if(isWhiteTurn){
                  if(Player1Timer.secondsLeft == 0){
                    Player1Timer.secondsLeft = 59;
                    Player1Timer.minutesLeft--;
                  }
                  else{
                    Player1Timer.secondsLeft--;
                  }
                }
                else{
                    if(Player2Timer.secondsLeft == 0){
                      Player2Timer.secondsLeft = 59;
                      Player2Timer.minutesLeft--;
                    }
                    else{
                      Player2Timer.secondsLeft--;
                    }
                }
              });
            }else{
              time.cancel();
              setState(() {
                isGameStarted = false;
              });
              
            }
          }
        });
      }
    void switchTurn(bool isWhite){
      setState(() {
        isWhiteTurn = isWhite;
      });
    }
    void switchTheGameState(){
      setState(() {
        isGamePaused = !isGamePaused;
      });
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text("Player 2",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16
                ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Player2Timer.minutesLeft == 0 ? Colors.redAccent : Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(Player2Timer.getTimeFormat(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Player2Timer.minutesLeft == 0 ? Colors.white : Colors.black
                  ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 20
            ),
            /*Image.asset(
              "assets/ChessAssets/chess_boards/board.png",
              
              ),*/
            ChessBoard(isGameRunning: !isGamePaused && isGameStarted , changeTurn: switchTurn),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [Text("Player 1",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16
                )
                ),
                
                Container(
                  decoration: BoxDecoration(
                    color: Player1Timer.minutesLeft == 0 ? Colors.redAccent: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(Player1Timer.getTimeFormat(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Player1Timer.minutesLeft == 0 ?  Colors.white : Colors.black
                  ),
                )
              )
              ]),
              SizedBox(
                height: 20,
              ),
              if(!isGameStarted)
              ...[GestureDetector(
                
                child: Container(
                  height: 30,
                  width: 200,
                  decoration: BoxDecoration(
                    
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child: Text("start game",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white
                  ),
                  textAlign: TextAlign.center,
                  ),
                ),
                onTap: () {
                  print("timer started");
                  TimerCountdown();
                },
              ),
              SizedBox(
                height: 20,
              )],
              /*GestureDetector(
                onTap: () {
                  switchTurn();
                  for(int i = 0;i < 8;i++){

                    print(board[i]);
                  }
                },
                child: Container(
                  height: 30,
                  width: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.black
                  ),
                  child: Text(
                    "show board",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                    ),
                    textAlign: TextAlign.center,
                    ),
                ),
              ),
              SizedBox(
                height: 20,
              ),*/
              if(isGameStarted)
              GestureDetector(
                onTap: () {
                  switchTheGameState();
                },
                child: Container(
                  height: 30,
                  width: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.black
                  ),
                  child: Text(
                    isGamePaused ? "continue the game":"pause the game",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                    ),
                    textAlign: TextAlign.center,
                    ),
                ),
              )
          ],
        )
      ),
    );
  }
}