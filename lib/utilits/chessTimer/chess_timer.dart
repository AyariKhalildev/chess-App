

class ChessTimer {
  int secondsLeft;
  int minutesLeft;
  ChessTimer({required this.minutesLeft,required this.secondsLeft});
  String getTimeFormat(){
    return "${minutesLeft > 9 ? minutesLeft : '0' + minutesLeft.toString()}:${secondsLeft > 9 ? secondsLeft : '0' + secondsLeft.toString()}";
  }
}