import 'dart:math';
import 'package:flutter/material.dart';

class PracticePage extends StatefulWidget {
  const PracticePage({super.key});

  @override
  State<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends State<PracticePage> {
  int _currentType = 0; // 0: 看图选拼音, 1: 拼音选汉字, 2: 拼音乐园
  int _score = 0;
  int _totalQuestions = 0;
  bool _showingResult = false;
  bool? _lastAnswerCorrect;

  // 练习数据
  final List<Map<String, String>> _pinyinPractice = [
    {'word': '🐱 猫', 'answer': 'māo', 'options': 'māo,fāng,mǎ,lù'},
    {'word': '🐶 狗', 'answer': 'gǒu', 'options': 'gǒu,māo,shū,huā'},
    {'word': '🌹 花', 'answer': 'huā', 'options': 'huā,cǎo,shuǐ,huǒ'},
    {'word': '🌟 星', 'answer': 'xīng', 'options': 'xīng,yuè,tài,shān'},
    {'word': '🌙 月', 'answer': 'yuè', 'options': 'yuè,xīng,tài,shān'},
    {'word': '☀️ 阳', 'answer': 'yáng', 'options': 'yáng,shuǐ,huǒ,fēng'},
    {'word': '🍎 苹果', 'answer': 'píng guǒ', 'options': 'píng guǒ,xiāng jiāo, jú zi, cǎo méi'},
    {'word': '🚗 汽车', 'answer': 'qì chē', 'options': 'qì chē,huǒ chē, zì xíng chē, fēi jī'},
    {'word': '👨 爸爸', 'answer': 'bà ba', 'options': 'bà ba,mā ma,jiě jie,gē ge'},
    {'word': '👩 妈妈', 'answer': 'mā ma', 'options': 'mā ma,bà ba,jiě jie,gē ge'},
  ];

  final List<Map<String, String>> _hanziPractice = [
    {'pinyin': 'māo', 'answer': '猫', 'options': '猫,狗,鸟,鱼'},
    {'pinyin': 'huā', 'answer': '花', 'options': '草,花,树,石'},
    {'pinyin': 'shuǐ', 'answer': '水', 'options': '火,土,水,木'},
    {'pinyin': 'rì', 'answer': '日', 'options': '月,日,星,云'},
    {'pinyin': 'yuè', 'answer': '月', 'options': '日,月,年,时'},
    {'pinyin': 'tiān', 'answer': '天', 'options': '地,天,上,下'},
    {'pinyin': 'dà', 'answer': '大', 'options': '小,大,中,人'},
    {'pinyin': 'xiǎo', 'answer': '小', 'options': '大,小,多,少'},
    {'pinyin': 'shān', 'answer': '山', 'options': '山,水,火,土'},
    {'pinyin': 'kǒu', 'answer': '口', 'options': '目,耳,口,手'},
  ];

  final List<Map<String, String>> _pinyinCombine = [
    {'shengmu': 'b', 'yunmu': 'ā', 'result': 'bā', 'word': '八'},
    {'shengmu': 'm', 'yunmu': 'ā', 'result': 'mā', 'word': '妈'},
    {'shengmu': 'd', 'yunmu': 'à', 'result': 'dà', 'word': '大'},
    {'shengmu': 'x', 'yunmu': 'iǎo', 'result': 'xiǎo', 'word': '小'},
    {'shengmu': 't', 'yunmu': 'iān', 'result': 'tiān', 'word': '天'},
    {'shengmu': 'r', 'yunmu': 'ì', 'result': 'rì', 'word': '日'},
  ];

  int _currentIndex = 0;
  late List<Map<String, String>> _currentData;

  @override
  void initState() {
    super.initState();
    _currentData = _pinyinPractice;
  }

  void _selectType(int type) {
    setState(() {
      _currentType = type;
      _score = 0;
      _totalQuestions = 0;
      _currentIndex = 0;
      _showingResult = false;
      switch (type) {
        case 0:
          _currentData = _pinyinPractice;
          break;
        case 1:
          _currentData = _hanziPractice;
          break;
        case 2:
          _currentData = _pinyinCombine;
          break;
      }
      _currentData = List.from(_currentData)..shuffle(Random());
    });
  }

  void _checkAnswer(String answer) {
    final correct = _currentType == 2
        ? _currentData[_currentIndex]['result'] == answer
        : _currentData[_currentIndex]['answer'] == answer;
    
    setState(() {
      _showingResult = true;
      _lastAnswerCorrect = correct;
      if (correct) _score++;
      _totalQuestions++;
    });

    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          _showingResult = false;
          _currentIndex = (_currentIndex + 1) % _currentData.length;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF6B5B95)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '🎮 互动练习',
          style: TextStyle(
            color: Color(0xFF6B5B95),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE66D).withOpacity(0.3),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Text('🏆', style: TextStyle(fontSize: 16)),
                const SizedBox(width: 4),
                Text(
                  '$_score/$_totalQuestions',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6B5B95),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // 练习类型选择
          _buildTypeSelector(),
          // 练习内容
          Expanded(
            child: _showingResult ? _buildResult() : _buildPractice(),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeSelector() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6B5B95).withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildTypeButton('📖', '看图选拼音', 0),
          _buildTypeButton('✍️', '拼音选汉字', 1),
          _buildTypeButton('🎵', '拼音乐园', 2),
        ],
      ),
    );
  }

  Widget _buildTypeButton(String emoji, String title, int type) {
    final isSelected = _currentType == type;
    return Expanded(
      child: GestureDetector(
        onTap: () => _selectType(type),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF4ECDC4) : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 20)),
              const SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF9B8FC7),
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPractice() {
    if (_currentData.isEmpty) {
      return const Center(
        child: Text('加载中...', style: TextStyle(fontSize: 20)),
      );
    }

    final current = _currentData[_currentIndex];
    
    if (_currentType == 2) {
      // 拼音乐园
      return _buildPinyinCombine(current);
    }

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // 题目区域
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6B5B95).withOpacity(0.1),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (_currentType == 0)
                    Text(
                      current['word']!,
                      style: const TextStyle(fontSize: 60),
                    )
                  else
                    Column(
                      children: [
                        const Text('请选出正确的汉字', style: TextStyle(fontSize: 18, color: Color(0xFF9B8FC7))),
                        const SizedBox(height: 10),
                        Text(
                          current['pinyin']!,
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6B5B95),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          // 选项区域
          Expanded(
            flex: 2,
            child: _buildOptions(current),
          ),
        ],
      ),
    );
  }

  Widget _buildOptions(Map<String, String> current) {
    final options = current['options']!.split(',');
    
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1.5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: options.map((option) {
        return _buildOptionButton(option);
      }).toList(),
    );
  }

  Widget _buildOptionButton(String option) {
    return GestureDetector(
      onTap: () => _checkAnswer(option),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF9B8FC7).withOpacity(0.3), width: 2),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6B5B95).withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            option,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6B5B95),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPinyinCombine(Map<String, String> current) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text(
            '🎵 把声母和韵母拼在一起！',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6B5B95),
            ),
          ),
          const SizedBox(height: 40),
          // 拼音声母韵母展示
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildPinyinBox(current['shengmu']!, const Color(0xFFFF6B6B)),
              const SizedBox(width: 20),
              const Text(
                '+',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9B8FC7),
                ),
              ),
              const SizedBox(width: 20),
              _buildPinyinBox(current['yunmu']!, const Color(0xFF4ECDC4)),
              const SizedBox(width: 20),
              const Text(
                '=',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9B8FC7),
                ),
              ),
              const SizedBox(width: 20),
              _buildPinyinBox('?', const Color(0xFFFFE66D)),
            ],
          ),
          const SizedBox(height: 50),
          // 选项
          Wrap(
            spacing: 15,
            runSpacing: 15,
            alignment: WrapAlignment.center,
            children: [
              _buildCombineOption(current['result']!, current['word']!),
              _buildCombineOption('māo', '?'),
              _buildCombineOption('huā', '?'),
              _buildCombineOption('gǒu', '?'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPinyinBox(String text, Color color) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color, width: 2),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }

  Widget _buildCombineOption(String pinyin, String word) {
    return GestureDetector(
      onTap: () => _checkAnswer(pinyin),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6B5B95).withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              pinyin,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6B5B95),
              ),
            ),
            Text(
              word,
              style: const TextStyle(
                fontSize: 24,
                color: Color(0xFF9B8FC7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResult() {
    final isCorrect = _lastAnswerCorrect ?? false;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: isCorrect
                  ? const Color(0xFF4ECDC4).withOpacity(0.2)
                  : const Color(0xFFFF6B6B).withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                isCorrect ? '🎉' : '😊',
                style: const TextStyle(fontSize: 80),
              ),
            ),
          ),
          const SizedBox(height: 30),
          Text(
            isCorrect ? '太棒了！' : '加油哦！',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: isCorrect ? const Color(0xFF4ECDC4) : const Color(0xFFFF6B6B),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            isCorrect ? '你答对了！' : '下次一定行！',
            style: const TextStyle(
              fontSize: 18,
              color: Color(0xFF9B8FC7),
            ),
          ),
        ],
      ),
    );
  }
}
