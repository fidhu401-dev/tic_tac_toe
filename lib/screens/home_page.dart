
import 'dart:math' as math;
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> board = List.filled(9, '');

  String currentPlayer = 'X';
  String winner = '';
  bool isDraw = false;

  int player1Score = 0;
  int player2Score = 0;

  List<int> winningCells = [];

  final List<List<int>> winningCombinations = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];

  void makeMove(int index) {
    if (board[index] != '' || winner != '' || isDraw) {
      return;
    }

    setState(() {
      board[index] = currentPlayer;

      checkWinner();

      if (winner == '') {
        if (!board.contains('')) {
          isDraw = true;
        } else {
          currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
        }
      }
    });
  }

  void checkWinner() {
    for (var combination in winningCombinations) {
      String first = board[combination[0]];
      String second = board[combination[1]];
      String third = board[combination[2]];

      if (first != '' && first == second && second == third) {
        winner = first;
        winningCells = List.from(combination);

        if (winner == 'X') {
          player1Score++;
        } else {
          player2Score++;
        }

        break;
      }
    }
  }

  void restartGame() {
    setState(() {
      board = List.filled(9, '');
      currentPlayer = 'X';
      winner = '';
      isDraw = false;
      winningCells = [];
    });
  }

  void resetScore() {
    setState(() {
      player1Score = 0;
      player2Score = 0;
      board = List.filled(9, '');
      currentPlayer = 'X';
      winner = '';
      isDraw = false;
      winningCells = [];
    });
  }

  Widget buildPlayerCard({
    required String playerName,
    required String symbol,
    required int score,
    required Color playerColor,
    required bool isActive,
    required bool isWinner,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 10,
        ),
        decoration: BoxDecoration(
          color: isWinner
              ? const Color(0xFF14532D)
              : const Color(0xFF252A43),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isWinner
                ? Colors.greenAccent
                : isActive
                    ? playerColor
                    : Colors.white12,
            width: isWinner || isActive ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Text(
              playerName,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              symbol,
              style: TextStyle(
                color: isWinner ? Colors.greenAccent : playerColor,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              score.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              isWinner
                  ? 'WINNER!'
                  : isActive && winner == '' && !isDraw
                      ? 'YOUR TURN'
                      : 'PLAYER',
              style: TextStyle(
                color: isWinner
                    ? Colors.greenAccent
                    : isActive
                        ? playerColor
                        : Colors.white38,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildGameBox(int index) {
    bool isWinningCell = winningCells.contains(index);

    return GestureDetector(
      onTap: () => makeMove(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isWinningCell
                ? [
                    const Color(0xFF14532D),
                    const Color(0xFF166534),
                    const Color(0xFF14532D),
                  ]
                : [
                    const Color(0xFF35415F),
                    const Color(0xFF252A43),
                    const Color(0xFF35415F),
                  ],
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isWinningCell
                ? Colors.greenAccent
                : Colors.cyanAccent.withValues(alpha: 0.35),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: isWinningCell
                  ? Colors.greenAccent.withValues(alpha: 0.2)
                  : Colors.cyanAccent.withValues(alpha: 0.08),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Center(
          child: AnimatedScale(
            scale: board[index] == '' ? 0.7 : 1,
            duration: const Duration(milliseconds: 200),
            child: Text(
              board[index],
              style: TextStyle(
                fontSize: 55,
                fontWeight: FontWeight.bold,
                color: board[index] == 'X'
                    ? Colors.cyanAccent
                    : Colors.orangeAccent,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double boardSize = math.min(screenWidth - 40, 420.0);

    return Scaffold(
      backgroundColor: const Color(0xFF171A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF171A2E),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Tic Tac Toe',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 10),

              if (winner != '')
                Text(
                  'Player $winner Wins!',
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                )
              else if (isDraw)
                const Text(
                  "It's a Draw!",
                  style: TextStyle(
                    color: Colors.orangeAccent,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                )
              else
                Text(
                  "Player $currentPlayer's Turn",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),

              const SizedBox(height: 25),

              Row(
                children: [
                  buildPlayerCard(
                    playerName: 'PLAYER 1',
                    symbol: 'X',
                    score: player1Score,
                    playerColor: Colors.cyanAccent,
                    isActive: currentPlayer == 'X' &&
                        winner == '' &&
                        !isDraw,
                    isWinner: winner == 'X',
                  ),
                  const SizedBox(width: 15),
                  buildPlayerCard(
                    playerName: 'PLAYER 2',
                    symbol: 'O',
                    score: player2Score,
                    playerColor: Colors.orangeAccent,
                    isActive: currentPlayer == 'O' &&
                        winner == '' &&
                        !isDraw,
                    isWinner: winner == 'O',
                  ),
                ],
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: boardSize,
                height: boardSize,
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemCount: 9,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    return buildGameBox(index);
                  },
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: restartGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyanAccent,
                    foregroundColor: const Color(0xFF171A2E),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text(
                    'Restart Game',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  onPressed: resetScore,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.orangeAccent,
                    side: const BorderSide(
                      color: Colors.orangeAccent,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Reset Score',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
