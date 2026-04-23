import 'package:flutter/material.dart';
import '../../data/math_data.dart';
import '../../utils/constants.dart';
import '../../widgets/common_widgets.dart';

class MultiplicationPage extends StatefulWidget {
  const MultiplicationPage({super.key});

  @override
  State<MultiplicationPage> createState() => _MultiplicationPageState();
}

class _MultiplicationPageState extends State<MultiplicationPage> {
  int _selectedTable = 0; // 0-8 对应 2-9乘法表
  bool _isGameMode = false;
  int _currentIndex = 0;
  int _correctCount = 0;
  int _totalCount = 0;
  int _selectedAnswer = -1;
  bool _showResult = false;
  bool? _isCorrect;
  
  List<MultiplicationItem> _gameItems = [];
  List<int> _options = [];

  final List<int> _tables = [2, 3, 4, 5, 6, 7, 8, 9];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.mathPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '✖️ 乘法口诀',
          style: TextStyle(
            color: AppColors.mathPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              _isGameMode ? Icons.book : Icons.gamepad,
              color: AppColors.mathPrimary,
            ),
            onPressed: () {
              setState(() {
                _isGameMode = !_isGameMode;
                if (_isGameMode) {
                  _startGame();
                }
              });
            },
          ),
        ],
      ),
      body: _isGameMode ? _buildGameView() : _buildTableView(),
    );
  }

  Widget _buildTableView() {
    return Column(
      children: [
        // 顶部介绍
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.mathPrimary.withOpacity(0.2),
                AppColors.englishPrimary.withOpacity(0.2),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const Text('🎓', style: TextStyle(fontSize: 40)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '乘法口诀表',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.mathPrimary,
                      ),
                    ),
                    Text(
                      '点击数字查看对应的乘法口诀',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.mathPrimary.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // 乘法表选择
        SizedBox(
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _tables.length,
            itemBuilder: (context, index) {
              final table = _tables[index];
              final isSelected = _selectedTable == index;
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedTable = index),
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.mathPrimary : Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: AppColors.mathPrimary.withOpacity(0.3),
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.mathPrimary.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        '$table',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.white : AppColors.mathPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        // 口诀表展示
        Expanded(
          child: _buildMultiplicationTable(),
        ),
      ],
    );
  }

  Widget _buildMultiplicationTable() {
    final table = _tables[_selectedTable];
    final items = multiplicationTable.where((item) => item.multiplier == 1 || item.multiplicand == table || item.multiplier == table).toList();
    
    // 简化显示：显示该表的完整口诀
    final displayItems = <MultiplicationItem>[];
    for (int i = 1; i <= table; i++) {
      final item = multiplicationTable.firstWhere(
        (e) => e.multiplier == i && e.multiplicand == table,
        orElse: () => MultiplicationItem(
          multiplier: i,
          multiplicand: table,
          formula: '${i}x$table',
          result: '${i * table}',
        ),
      );
      displayItems.add(item);
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.mathPrimary.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // 表头
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.mathPrimary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${table}的乘法口诀',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.mathPrimary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // 口诀列表
          Expanded(
            child: ListView.builder(
              itemCount: displayItems.length,
              itemBuilder: (context, index) {
                final item = displayItems[index];
                return _buildTableRow(item, index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableRow(MultiplicationItem item, int index) {
    final colors = [
      AppColors.mathPrimary,
      AppColors.chinesePrimary,
      AppColors.englishPrimary,
      AppColors.rewardPrimary,
      AppColors.mathPrimary,
    ];
    final color = colors[index % colors.length];

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '${item.multiplier}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '×',
            style: TextStyle(
              fontSize: 18,
              color: color,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '${item.multiplicand}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '=',
            style: TextStyle(
              fontSize: 18,
              color: color,
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              item.result,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const Spacer(),
          Text(
            '${item.multiplier * item.multiplicand}',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  void _startGame() {
    _gameItems = multiplicationTable.toList()..shuffle();
    _gameItems = _gameItems.take(10).toList();
    _currentIndex = 0;
    _correctCount = 0;
    _totalCount = 0;
    _selectedAnswer = -1;
    _showResult = false;
    _generateOptions();
  }

  void _generateOptions() {
    if (_currentIndex >= _gameItems.length) {
      _showGameOver();
      return;
    }
    
    final item = _gameItems[_currentIndex];
    final correctAnswer = item.multiplier * item.multiplicand;
    
    final options = <int>{correctAnswer};
    final random = DateTime.now().millisecondsSinceEpoch;
    for (int i = 0; options.length < 4 && i < 100; i++) {
      final wrongAnswer = ((random * (i + 1)) % 80) + 2;
      if (wrongAnswer != correctAnswer) {
        options.add(wrongAnswer);
      }
    }
    
    _options = options.toList()..shuffle();
  }

  void _selectAnswer(int answer) {
    final item = _gameItems[_currentIndex];
    final correctAnswer = item.multiplier * item.multiplicand;
    final isCorrect = answer == correctAnswer;
    
    setState(() {
      _selectedAnswer = answer;
      _isCorrect = isCorrect;
      _showResult = true;
      _totalCount++;
      if (isCorrect) _correctCount++;
    });
    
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

  void _showGameOver() {
    final accuracy = _totalCount > 0 ? (_correctCount / _totalCount * 100).toInt() : 0;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Column(
          children: [
            Text(
              accuracy >= 80 ? '🎉' : (accuracy >= 60 ? '👍' : '💪'),
              style: const TextStyle(fontSize: 48),
            ),
            const SizedBox(height: 8),
            const Text('闯关完成！'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildResultRow('正确', '$_correctCount/$_totalCount'),
            _buildResultRow('正确率', '$accuracy%'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => _isGameMode = false);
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
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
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
          Text(label),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.mathPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameView() {
    if (_gameItems.isEmpty || _currentIndex >= _gameItems.length) {
      return const Center(child: CircularProgressIndicator());
    }
    
    final item = _gameItems[_currentIndex];
    
    return Stack(
      children: [
        Column(
          children: [
            // 进度
            Container(
              margin: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: _currentIndex / _gameItems.length,
                        backgroundColor: AppColors.mathPrimary.withOpacity(0.2),
                        valueColor: const AlwaysStoppedAnimation(AppColors.mathPrimary),
                        minHeight: 8,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    '${_currentIndex + 1}/${_gameItems.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.mathPrimary,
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
                    const Text(
                      '快速回答',
                      style: TextStyle(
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
                        '${item.multiplier} × ${item.multiplicand} = ?',
                        style: const TextStyle(
                          fontSize: 48,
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
                      children: _options.map((answer) {
                        return _buildAnswerButton(answer, item);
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

  Widget _buildAnswerButton(int answer, MultiplicationItem item) {
    final correctAnswer = item.multiplier * item.multiplicand;
    
    Color bgColor = Colors.white;
    Color borderColor = AppColors.mathPrimary.withOpacity(0.3);
    Color textColor = AppColors.mathPrimary;
    
    if (_showResult) {
      if (answer == correctAnswer) {
        bgColor = Colors.green;
        borderColor = Colors.green;
        textColor = Colors.white;
      } else if (answer == _selectedAnswer) {
        bgColor = Colors.red;
        borderColor = Colors.red;
        textColor = Colors.white;
      }
    }

    return GestureDetector(
      onTap: () => _selectAnswer(answer),
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 3),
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
