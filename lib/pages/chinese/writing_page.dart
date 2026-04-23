import 'package:flutter/material.dart';
import '../../utils/constants.dart';

// 笔画数据
class StrokeItem {
  final String name;
  final String description;
  final String emoji;

  const StrokeItem({
    required this.name,
    required this.description,
    required this.emoji,
  });
}

const List<StrokeItem> basicStrokes = [
  StrokeItem(name: '横', description: '从左到右，轻轻倾斜', emoji: '➖'),
  StrokeItem(name: '竖', description: '从上到下，要写直', emoji: '|'),
  StrokeItem(name: '撇', description: '从右上到左下，要舒展', emoji: '◡'),
  StrokeItem(name: '捺', description: '从左上到右下，要有脚', emoji: '∖'),
  StrokeItem(name: '点', description: '轻轻一点，由轻到重', emoji: '•'),
  StrokeItem(name: '折', description: '转角处要顿一下', emoji: '└'),
  StrokeItem(name: '钩', description: '收笔时快速挑出', emoji: '亅'),
  StrokeItem(name: '提', description: '由重到轻，快速向上', emoji: '⺿'),
];

class WritingPage extends StatefulWidget {
  const WritingPage({super.key});

  @override
  State<WritingPage> createState() => _WritingPageState();
}

class _WritingPageState extends State<WritingPage> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.rewardPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '📝 写字练习',
          style: TextStyle(
            color: AppColors.rewardPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Tab选择
          _buildTabBar(),
          // 内容
          Expanded(
            child: IndexedStack(
              index: _selectedTab,
              children: [
                _buildStrokeGuide(),
                _buildTracingPractice(),
                _buildFreePractice(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    final tabs = [
      {'title': '笔画示范', 'icon': '✒️'},
      {'title': '描红练习', 'icon': '📄'},
      {'title': '自由书写', 'icon': '🖊️'},
    ];
    
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: AppColors.rewardPrimary.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: tabs.asMap().entries.map((entry) {
          final index = entry.key;
          final tab = entry.value;
          final isSelected = index == _selectedTab;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.rewardPrimary : Colors.transparent,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  children: [
                    Text(tab['icon']!, style: const TextStyle(fontSize: 20)),
                    const SizedBox(height: 2),
                    Text(
                      tab['title']!,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : AppColors.rewardPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildStrokeGuide() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.1,
      ),
      itemCount: basicStrokes.length,
      itemBuilder: (context, index) {
        final stroke = basicStrokes[index];
        return _buildStrokeCard(stroke, index);
      },
    );
  }

  Widget _buildStrokeCard(StrokeItem stroke, int index) {
    final colors = [
      AppColors.rewardPrimary,
      AppColors.chinesePrimary,
      AppColors.mathPrimary,
      AppColors.englishPrimary,
      AppColors.rewardPrimary,
      AppColors.chinesePrimary,
      AppColors.mathPrimary,
      AppColors.englishPrimary,
    ];
    final color = colors[index % colors.length];

    return GestureDetector(
      onTap: () => _showStrokeDetail(stroke, color),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  stroke.emoji,
                  style: TextStyle(
                    fontSize: 32,
                    color: color,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              stroke.name,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              '笔画',
              style: TextStyle(
                fontSize: 12,
                color: color.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showStrokeDetail(StrokeItem stroke, Color color) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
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
            const SizedBox(height: 24),
            // 笔画名称
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 3),
              ),
              child: Center(
                child: Text(
                  stroke.emoji,
                  style: TextStyle(
                    fontSize: 48,
                    color: color,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              stroke.name,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '笔画',
              style: TextStyle(
                fontSize: 14,
                color: color.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 20),
            // 书写提示
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.05),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb_outline, color: AppColors.englishPrimary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      stroke.description,
                      style: TextStyle(
                        fontSize: 16,
                        color: color.withOpacity(0.8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTracingPractice() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildTracingCard('人', 'rén', '2画', AppColors.chinesePrimary),
          const SizedBox(height: 16),
          _buildTracingCard('大', 'dà', '3画', AppColors.mathPrimary),
          const SizedBox(height: 16),
          _buildTracingCard('小', 'xiǎo', '3画', AppColors.englishPrimary),
          const SizedBox(height: 16),
          _buildTracingCard('中', 'zhōng', '4画', AppColors.rewardPrimary),
        ],
      ),
    );
  }

  Widget _buildTracingCard(String hanzi, String pinyin, String strokes, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // 田字格
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: color.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withOpacity(0.3), width: 2),
            ),
            child: Stack(
              children: [
                // 田字格线
                Positioned(
                  left: 50,
                  top: 0,
                  bottom: 0,
                  child: Container(width: 1, color: color.withOpacity(0.2)),
                ),
                Positioned(
                  top: 50,
                  left: 0,
                  right: 0,
                  child: Container(height: 1, color: color.withOpacity(0.2)),
                ),
                // 示范字
                Center(
                  child: Text(
                    hanzi,
                    style: TextStyle(
                      fontSize: 48,
                      color: color.withOpacity(0.3),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          // 信息
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hanzi,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  pinyin,
                  style: TextStyle(
                    fontSize: 16,
                    color: color.withOpacity(0.7),
                  ),
                ),
                Text(
                  strokes,
                  style: TextStyle(
                    fontSize: 14,
                    color: color.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
          // 提示
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              '描红',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFreePractice() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.rewardPrimary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(Icons.edit, color: AppColors.rewardPrimary),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '在下方田字格中自由书写练习',
                    style: TextStyle(
                      color: AppColors.rewardPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // 自由书写区域
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.rewardPrimary.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // 田字格
                  Positioned.fill(
                    child: CustomPaint(
                      painter: TianZiGePainter(),
                    ),
                  ),
                  // 中心提示
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.gesture,
                          size: 64,
                          color: AppColors.rewardPrimary.withOpacity(0.3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '开始书写',
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColors.rewardPrimary.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // 清除按钮
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.refresh),
            label: const Text('清除'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.rewardPrimary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 田字格画笔
class TianZiGePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.rewardPrimary.withOpacity(0.2)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    // 计算格子尺寸
    final cellWidth = size.width / 3;
    final cellHeight = size.height / 3;

    // 绘制竖线
    for (int i = 0; i <= 3; i++) {
      canvas.drawLine(
        Offset(cellWidth * i, 0),
        Offset(cellWidth * i, size.height),
        paint,
      );
    }

    // 绘制横线
    for (int i = 0; i <= 3; i++) {
      canvas.drawLine(
        Offset(0, cellHeight * i),
        Offset(size.width, cellHeight * i),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
