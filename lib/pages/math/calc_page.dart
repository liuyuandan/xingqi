import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../data/math_data.dart';
import '../../utils/constants.dart';
import '../../widgets/common_widgets.dart';

class CalcPage extends StatefulWidget {
  const CalcPage({super.key});

  @override
  State<CalcPage> createState() => _CalcPageState();
}

class _CalcPageState extends State<CalcPage> {
  int _selectedLevel = 0; // 0: 10以内, 1: 20以内, 2: 乘法
  bool _isGameStarted = false;
  bool _showResult = false;
  bool? _isCorrect;
  
  int _currentIndex = 0;
  int _correctCount = 0;
  int _totalCount = 0;
  int _timeLeft = 60;
  Timer? _timer;
  
  List<CalcProblem> _problems = [];
  List<int> _answerOptions = [];
  int _selectedAnswer = -1;

  final List<Map<String, dynamic>> _levels = [
    {'title': '10以内', 'icon': '🔢', 'color': AppColors.mathPrimary},
    {'title': '20以内', 'icon': '✨', 'color': AppColors.chinesePrimary},
    {'title': '乘法练习', 'icon': '✖️', 'color': AppColors.rewardPrimary},
  ];

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startGame() {
    setState(() {
      _isGameStarted = true;
      _correctCount = 0;
      _totalCount = 0;
      _currentIndex = 0;
      _timeLeft = 60;
      _isCorrect = null;
      _showResult = false;
      
      // 根据难度生成题目
      switch (_selectedLevel) {
        case 0:
          _problems = generateCalcProblems1_10();
          break;
        case 1:
          _problems = generateCalcProblems11_20();
          break;
        case 2:
          _problems = generateMultiplicationProblems();
          break;
      }
      _problems.shuffle();
      
      _generateOptions();
    });
    
    // 启动计时器
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _timeLeft--;
        if (_timeLeft <= 0) {
          _endGame();
        }
      });
    });
  }

  void _generateOptions() {
    if (_currentIndex >= _problems.length) {
      _problems.shuffle();
      _currentIndex = 0;
    }
    
    final problem = _problems[_currentIndex];
    final correctAnswer = problem.answer;
    
    // 生成3个错误选项
    final random = Random();
    final options = <int>{correctAnswer};
    while (options.length < 4) {
      int wrongAnswer;
      if (problem.operator == '+') {
        wrongAnswer = random.nextInt(20) + 1;
      } else if (problem.operator == '-') {
        wrongAnswer = random.nextInt(problem.num1) + 1;
      } else {
        wrongAnswer = random.nextInt(81) + 4;
      }
      if (wrongAnswer != correctAnswer && wrongAnswer > 0) {
        options.add(wrongAnswer);
      }
    }
    
    _answerOptions = options.toList()..shuffle();
    _selectedAnswer = -1;
  }

  void _selectAnswer(int answer) {
    if (_showResult) return;
    
    final problem = _problems[_currentIndex];
    final isCorrect = answer == problem.answer;
    
    setState(() {
      _selectedAnswer = answer;
      _isCorrect = isCorrect;
      _showResult = true;
      _totalCount++;
      if (isCorrect) {
        _correctCount++;
      }
    });
    
    // 1秒后进入下一题
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          _currentIndex++;
          _showResult = false;
          _isCorrect = null;
          _generateOptions();
        });
      }
    });
  }

  void _endGame() {
    _timer?.cancel();
    _showGameOverDialog();
  }

  void _showGameOverDialog() {
    final accuracy = _totalCount > 0 ? (_correctCount / _totalCount * 100).toInt() : 0;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Column(
          children: [
            Text(
              accuracy >= 80 ? '🎉' : (accuracy >= 60 ? '👍' : '💪'),
              style: const TextStyle(fontSize: 48),
            ),
            const SizedBox(height: 8),
            Text(
              accuracy >= 80 ? '太棒了！' : (accuracy >= 60 ? '还不错！' : '继续加油！'),
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildResultRow('用时', '${60 - _timeLeft}秒'),
            _buildResultRow('正确', '$_correctCount/$_totalCount'),
            _buildResultRow('正确率', '$accuracy%'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _isGameStarted = false;
              });
            },
            child: const Text('返回'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _startGame();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.mathPrimary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text('再来一次'),
          ),
        ],
      ),
    );
  }

  Widget _buildResultRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.mathPrimary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.mathPrimary),
          onPressed: () {
            _timer?.cancel();
            Navigator.pop(context);
          },
        ),
        title: const Text(
          '🧮 口算训练',
          style: TextStyle(
            color: AppColors.mathPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          if (_isGameStarted)
            Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _timeLeft <= 10 ? Colors.red : AppColors.mathPrimary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.timer, color: Colors.white, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    '$_timeLeft',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      body: _isGameStarted ? _buildGameView() : _buildLevelSelect(),
    );
  }

  Widget _buildLevelSelect() {
    return Column(
      children: [
        const SizedBox(height: 40),
        // 标题
        const Text(
          '选择难度',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.mathPrimary,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          '60秒限时挑战，看你能答对多少题！',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 40),
        // 难度选项
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: _levels.asMap().entries.map((entry) {
                final index = entry.key;
                final level = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _buildLevelCard(index, level),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLevelCard(int index, Map<String, dynamic> level) {
    final color = level['color'] as Color;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedLevel = index);
        _startGame();
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: cardDecoration(color, color.withOpacity(0.15)),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: iconDecoration(color),
              child: Center(
                child: Text(
                  level['icon'],
                  style: const TextStyle(fontSize: 32),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    level['title'],
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  Text(
                    index == 0 ? '加减法，数字1-10' : (index == 1 ? '加减法，数字1-20' : '乘法口诀练习'),
                    style: TextStyle(
                      fontSize: 14,
                      color: color.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.play_circle_fill, color: color, size: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildGameView() {
    final problem = _problems[_currentIndex];
    
    return Stack(
      children: [
        Column(
          children: [
            // 进度条
            Container(
              margin: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: _correctCount / 10,
                        backgroundColor: Colors.green.withOpacity(0.2),
                        valueColor: const AlwaysStoppedAnimation(Colors.green),
                        minHeight: 8,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.green, size: 20),
                        const SizedBox(width: 4),
                        Text(
                          '$_correctCount',
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // 题目
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '第 ${_currentIndex + 1} 题',
                      style: const TextStyle(
                        fontSize: 18,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.mathPrimary.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Text(
                        '${problem.num1} ${problem.operator} ${problem.num2}',
                        style: const TextStyle(
                          fontSize: 56,
                          fontWeight: FontWeight.bold,
                          color: AppColors.mathPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    // 答案选项
                    Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      alignment: WrapAlignment.center,
                      children: _answerOptions.map((answer) {
                        return _buildAnswerButton(answer);
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        // 结果反馈
        if (_showResult && _isCorrect != null)
          Positioned.fill(
            child: Container(
              color: Colors.black26,
              child: Center(
                child: ResultFeedback(
                  isCorrect: _isCorrect!,
                  onComplete: () {},
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildAnswerButton(int answer) {
    Color bgColor = Colors.white;
    Color borderColor = AppColors.mathPrimary.withOpacity(0.3);
    Color textColor = AppColors.mathPrimary;
    
    if (_showResult) {
      if (answer == _problems[_currentIndex].answer) {
        bgColor = Colors.green;
        borderColor = Colors.green;
        textColor = Colors.white;
      } else if (answer == _selectedAnswer) {
        bgColor = Colors.red;
        borderColor = Colors.red;
        textColor = Colors.white;
      }
    } else if (_selectedAnswer == answer) {
      borderColor = AppColors.mathPrimary;
    }

    return GestureDetector(
      onTap: () => _selectAnswer(answer),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 3),
          boxShadow: [
            BoxShadow(
              color: borderColor.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            '$answer',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}
