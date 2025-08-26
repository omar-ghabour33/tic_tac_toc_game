import 'package:flutter/material.dart';
import 'package:flutter_timer_countdown/flutter_timer_countdown.dart';
import 'board_button.dart';

class GameBoard extends StatefulWidget {
  static const String routeName = 'game_board';

  @override
  State<GameBoard> createState() => _GameBoardState();
}

class _GameBoardState extends State<GameBoard> {
  List<String> boardState = [
    '', '', '',
    '', '', '',
    '', '', '',
  ];

  late int player;

  String title = 'Player 1’s Turn';

  @override
  Widget build(BuildContext context) {
    player = ModalRoute
        .of(context)
        ?.settings
        .arguments as int;

    return Stack(
      children: [
        Image.asset('assets/images/background.png',
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 20),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(44),
                    color: Colors.white,
                  ),
                  child: TimerCountdown(
                    format: CountDownTimerFormat.secondsOnly,
                    endTime: DateTime.now().add(
                      Duration(
                        seconds: 30,
                      ),
                    ),
                    onEnd: () {
                      print("Timer finished");
                    },
                  ),

                  // Text('60',
                  // style: TextStyle(
                  //   fontSize: 32,
                  //   fontWeight: FontWeight.w600,
                  // ),),

                ),
                SizedBox(height: 32),
                Text(title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 36,
                    color: Colors.white,
                  ),),
                //----------------------------------------------
                SizedBox(height: 16),
                Expanded(
                  child: Container(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        BoardButton(text: boardState[0],
                          index: 0,
                          onBtnClick: onBtnClick,),
                        BoardButton(text: boardState[1],
                          index: 1,
                          onBtnClick: onBtnClick,),
                        BoardButton(text: boardState[2],
                          index: 2,
                          onBtnClick: onBtnClick,),
                      ],
                    ),
                  ),
                ),
                //----------------------------------------------
                Expanded(
                  child: Container(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        BoardButton(text: boardState[3],
                          index: 3,
                          onBtnClick: onBtnClick,),
                        BoardButton(text: boardState[4],
                          index: 4,
                          onBtnClick: onBtnClick,),
                        BoardButton(text: boardState[5],
                          index: 5,
                          onBtnClick: onBtnClick,),
                      ],
                    ),
                  ),
                ),
                //----------------------------------------------
                Expanded(
                  child: Container(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        BoardButton(text: boardState[6],
                          index: 6,
                          onBtnClick: onBtnClick,),
                        BoardButton(text: boardState[7],
                          index: 7,
                          onBtnClick: onBtnClick,),
                        BoardButton(text: boardState[8],
                          index: 8,
                          onBtnClick: onBtnClick,),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  int counter = 0;

  void onBtnClick(index) {
    if (boardState[index].isNotEmpty) {
      return;
    }
    if (counter % 2 == 0) {
      //todo: x turn
      title = 'Player 1’s Turn';
      boardState[index] = player == 1 ? 'x' : 'o';
    } else {
      //todo: o turn
      title = 'Player 2’s Turn';
      boardState[index] = player == 2 ? 'x' : 'o';
    }
    counter++;
    if (checkWinner('x')) {
      title = player == 1 ? 'Player 1’s Win' : 'Player 2’s Win';
      Future.delayed(Duration(seconds: 2), restBoard);
    } else if (checkWinner('o')) {
      title = player == 2 ? 'Player 1’s Win' : 'Player 2’s Win';
      Future.delayed(Duration(seconds: 2), restBoard);
    } else if (counter == 9) {
      restBoard();
    }
    setState(() {

    });
  }

  //-----------------------------------------------------
  bool checkWinner(String symbol) {
    //todo: rows
    /*
    if( boardState[0]== symbol &&
        boardState[1]== symbol &&
        boardState[2]== symbol){
      return true ;
    }if(boardState[3]== symbol &&
        boardState[4]== symbol &&
        boardState[5]== symbol){
      return true ;
    }if(boardState[6]== symbol &&
        boardState[7]== symbol &&
        boardState[8]== symbol){
      return true ;
    }
     */

    for (int i = 0; i < 9; i += 3) {
      if (boardState[i] == symbol &&
          boardState[i + 1] == symbol &&
          boardState[i + 2] == symbol) {
        return true;
      }
    }

    /*
    //todo: columns
    if( boardState[0]== symbol &&
        boardState[3]== symbol &&
        boardState[6]== symbol){
      return true ;
    }if(boardState[1]== symbol &&
        boardState[4]== symbol &&
        boardState[7]== symbol){
      return true ;
    }if(boardState[2]== symbol &&
        boardState[5]== symbol &&
        boardState[8]== symbol){
      return true ;
    }
     */

    for (int i = 0; i < 3; i++) {
      if (boardState[i] == symbol &&
          boardState[i + 3] == symbol &&
          boardState[i + 6] == symbol) {
        return true;
      }
    }

    //todo: diagonals
    if (boardState[0] == symbol &&
        boardState[4] == symbol &&
        boardState[8] == symbol) {
      return true;
    }
    if (boardState[2] == symbol &&
        boardState[4] == symbol &&
        boardState[6] == symbol) {
      return true;
    }
    return false;
  }

  //----------------------------------------------------
  void restBoard() {
    boardState = [
      '', '', '',
      '', '', '',
      '', '', '',
    ];
    counter = 0;
    setState(() {

    });
  }
}