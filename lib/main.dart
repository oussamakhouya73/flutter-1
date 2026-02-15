import 'package:flutter/material.dart';

void main() {
  runApp(const Xo3DGameApp());
}

class Xo3DGameApp extends StatelessWidget {
  const Xo3DGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'XO 3D',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5A5AF7)),
        scaffoldBackgroundColor: const Color(0xFF121426),
        useMaterial3: true,
      ),
      home: const Xo3DPage(),
    );
  }
}

class Xo3DPage extends StatefulWidget {
  const Xo3DPage({super.key});

  @override
  State<Xo3DPage> createState() => _Xo3DPageState();
}

class _Xo3DPageState extends State<Xo3DPage> {
  final List<String> _board = List.filled(9, '');
  String _currentPlayer = 'X';
  String _status = 'Player X turn';
  bool _isGameOver = false;

  void _playMove(int index) {
    if (_isGameOver || _board[index].isNotEmpty) {
      return;
    }

    setState(() {
      _board[index] = _currentPlayer;

      if (_hasWinner(_currentPlayer)) {
        _status = '🎉 Player $_currentPlayer wins!';
        _isGameOver = true;
        return;
      }

      if (_board.every((cell) => cell.isNotEmpty)) {
        _status = '🤝 Draw game';
        _isGameOver = true;
        return;
      }

      _currentPlayer = _currentPlayer == 'X' ? 'O' : 'X';
      _status = 'Player $_currentPlayer turn';
    });
  }

  bool _hasWinner(String player) {
    const winPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    return winPatterns.any((pattern) =>
        _board[pattern[0]] == player &&
        _board[pattern[1]] == player &&
        _board[pattern[2]] == player);
  }

  void _resetGame() {
    setState(() {
      for (var i = 0; i < _board.length; i++) {
        _board[i] = '';
      }
      _currentPlayer = 'X';
      _status = 'Player X turn';
      _isGameOver = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('XO 3D Game'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2A2F55), Color(0xFF1C1F3A)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x66000000),
                      blurRadius: 18,
                      offset: Offset(6, 8),
                    ),
                    BoxShadow(
                      color: Color(0x22FFFFFF),
                      blurRadius: 8,
                      offset: Offset(-2, -2),
                    ),
                  ],
                ),
                child: Text(
                  _status,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 9,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                      ),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () => _playMove(index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              gradient: const LinearGradient(
                                colors: [Color(0xFF303870), Color(0xFF252A50)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x77000000),
                                  blurRadius: 12,
                                  offset: Offset(6, 7),
                                ),
                                BoxShadow(
                                  color: Color(0x22FFFFFF),
                                  blurRadius: 5,
                                  offset: Offset(-2, -2),
                                ),
                              ],
                              border: Border.all(
                                color: Colors.white.withOpacity(0.08),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                _board[index],
                                style: TextStyle(
                                  fontSize: 54,
                                  fontWeight: FontWeight.w900,
                                  color: _board[index] == 'X'
                                      ? const Color(0xFF6EE7FF)
                                      : const Color(0xFFFFA2D5),
                                  shadows: const [
                                    Shadow(
                                      color: Color(0xAA000000),
                                      blurRadius: 10,
                                      offset: Offset(2, 3),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _resetGame,
                icon: const Icon(Icons.refresh),
                label: const Text('Restart Game'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  textStyle: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
