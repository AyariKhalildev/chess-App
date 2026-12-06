import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:chess_app/chessTimer/chess_timer.dart';
import 'package:flutter/material.dart';

class GamePlayScreen extends StatefulWidget{
  @override
  State<GamePlayScreen> createState() => GamePlayScreenState();
}
class GamePlayScreenState extends State<GamePlayScreen>{
  ChessTimer Player1Timer = ChessTimer(minutesLeft: 2,secondsLeft: 0);
  AudioPlayer audioPlayer = AudioPlayer();
  List<List<bool>> board = List.generate(
    8, 
    (ind) => List.filled(8, ind <= 1 || ind >= 6));
    void TimerCountdown(){
      Timer.periodic(Duration(seconds: 1), (time) async {
        if(Player1Timer.secondsLeft != 0 || Player1Timer.minutesLeft != 0){
          if(Player1Timer.minutesLeft == 1 && Player1Timer.secondsLeft == 0){
            await audioPlayer.play(AssetSource("soundEffects/timerSoundEffect.mp3"));
          }
          setState(() {
            if(Player1Timer.secondsLeft == 0){
              Player1Timer.secondsLeft = 59;
              Player1Timer.minutesLeft--;
            }
            else{
              Player1Timer.secondsLeft--;
            }
          });
        }else{
          time.cancel();
        }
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
                    color:  Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text("00:00",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 20
            ),
            Image.asset(
              "assets/ChessAssets/chess_boards/board.png",
              
              ),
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
              GestureDetector(
                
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
              )
          ],
        )
      ),
    );
  }
}