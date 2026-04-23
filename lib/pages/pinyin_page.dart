import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../data/pinyin_data.dart';

class PinyinPage extends StatefulWidget {
  const PinyinPage({super.key});

  @override
  State<PinyinPage> createState() => _PinyinPageState();
}

class _PinyinPageState extends State<PinyinPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late FlutterTts _flutterTts;
  int _selectedIndex = 0;
  bool _isSpeaking = false;

  final List<Map<String, dynamic>> _tabs = [
    {'title': '声母', 'icon': '🔤', 'color': const Color(0xFFFF6B6B)},
    {'title': '单韵母', 'icon': '🅰️', 'color': const Color(0xFF4ECDC4)},
    {'title': '复韵母', 'icon': '🅱️', 'color': const Color(0xFFFFE66D)},
    {'title': '整体认读', 'icon': '📖', 'color': const Color(0xFF95E1D3)},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _initTts();
  }

  void _initTts() async {
    _flutterTts = FlutterTts();
    
    // 设置中文发音
    await _flutterTts.setLanguage('zh-CN');
    await _flutterTts.setSpeechRate(0.5); // 语速稍慢，适合儿童
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setPitch(1.2); // 音调稍高，更活泼
    
    _flutterTts.setStartHandler(() {
      setState(() {
        _isSpeaking = true;
      });
    });
    
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _isSpeaking = false;
      });
    });
  }

  Future<void> _speak(String text) async {
    await _flutterTts.stop();
    await _flutterTts.speak(text);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _flutterTts.stop();
    super.dispose();
  }

  List<PinyinItem> _getCurrentList() {
    switch (_selectedIndex) {
      case 0:
        return shengmu;
      case 1:
        return danYunmu;
      case 2:
        return fuYunmu;
      case 3:
        return zhengti;
      default:
        return shengmu;
    }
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
          '📚 拼音学习',
          style: TextStyle(
            color: Color(0xFF6B5B95),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Tab栏
          Container(
            margin: const EdgeInsets.all(16),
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
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: _tabs[_selectedIndex]['color'],
                borderRadius: BorderRadius.circular(25),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: const Color(0xFF9B8FC7),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              tabs: _tabs.map((tab) {
                return Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(tab['icon']),
                      const SizedBox(width: 4),
                      Text(
                        tab['title'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          // 拼音网格
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: _tabs.map((tab) {
                return _buildPinyinGrid();
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPinyinGrid() {
    final items = _getCurrentList();
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.9,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildPinyinCard(item, index);
      },
    );
  }

  Widget _buildPinyinCard(PinyinItem item, int index) {
    final colors = [
      const Color(0xFFFF6B6B),
      const Color(0xFF4ECDC4),
      const Color(0xFFFFE66D),
      const Color(0xFF95E1D3),
      const Color(0xFF9B8FC7),
      const Color(0xFFFF8C42),
    ];
    final bgColor = colors[index % colors.length].withOpacity(0.15);
    final textColor = colors[index % colors.length];

    return GestureDetector(
      onTap: () => _showPinyinDetail(item, textColor),
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: textColor.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              item.letter,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            if (item.name != item.letter)
              Text(
                item.name,
                style: TextStyle(
                  fontSize: 14,
                  color: textColor.withOpacity(0.8),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showPinyinDetail(PinyinItem item, Color color) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 30),
              // 拼音字母大圆圈
              GestureDetector(
                onTap: () {
                  _speak(item.name);
                  setModalState(() {
                    _isSpeaking = true;
                  });
                },
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    shape: BoxShape.circle,
                    border: Border.all(color: color, width: 3),
                    boxShadow: _isSpeaking ? [
                      BoxShadow(
                        color: color.withOpacity(0.4),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ] : null,
                  ),
                  child: Center(
                    child: Text(
                      item.letter,
                      style: TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // 播放按钮
              ElevatedButton.icon(
                onPressed: () {
                  _speak(item.name);
                  setModalState(() {
                    _isSpeaking = true;
                  });
                },
                icon: Icon(
                  _isSpeaking ? Icons.volume_up : Icons.play_arrow,
                  color: Colors.white,
                ),
                label: Text(
                  _isSpeaking ? '正在播放...' : '🔊 点击听发音',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (item.exampleWord != null) ...[
                Text(
                  '✨ ${item.exampleWord} ✨',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => _speak(item.exampleWord ?? ''),
                  child: Text(
                    '${item.examplePinyin} 🔊',
                    style: TextStyle(
                      fontSize: 20,
                      color: color.withOpacity(0.7),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              Text(
                '🎵 跟我读：${item.name}',
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF6B5B95),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
