import 'package:flutter/material.dart';
import '../../utils/constants.dart';

// 课文数据
class TextItem {
  final String title;
  final String grade;
  final String content;
  final String pinyin;

  const TextItem({
    required this.title,
    required this.grade,
    required this.content,
    required this.pinyin,
  });
}

const List<TextItem> chineseTexts = [
  TextItem(
    title: '《秋天》',
    grade: '一年级上',
    content: '天气凉了，树叶黄了，一片片叶子从树上落下来。天空那么蓝，那么高。一群大雁往南飞，一会儿排成个人字，一会儿排成个一字。啊！秋天来了！',
    pinyin: 'tiān qì liáng le, shù yè huáng le, yī piàn piàn yè zi cóng shù shàng luò xià lái. tiān kōng nà me lán, nà me gāo. yī qún dà yàn wǎng nán fēi, yī huì er pái chéng gè rén zì, yī huì er pái chéng gè yī zì. a! qiū tiān lái le!',
  ),
  TextItem(
    title: '《小小的船》',
    grade: '一年级上',
    content: '弯弯的月儿小小的船，小小的船儿两头尖。我在小小的船里坐，只看见闪闪的星星蓝蓝的天。',
    pinyin: 'wān wān de yuè er xiǎo xiǎo de chuán, xiǎo xiǎo de chuán er liǎng tóu jiān. wǒ zài xiǎo xiǎo de chuán lǐ zuò, zhǐ kàn jiàn shǎn shǎn de xīng xīng lán lán de tiān.',
  ),
  TextItem(
    title: '《江南》',
    grade: '一年级上',
    content: '江南可采莲，莲叶何田田。鱼戏莲叶间，鱼戏莲叶东，鱼戏莲叶西，鱼戏莲叶南，鱼戏莲叶北。',
    pinyin: 'jiāng nán kě cǎi lián, lián yè hé tián tián. yú xì lián yè jiān, yú xì lián yè dōng, yú xì lián yè xī, yú xì lián yè nán, yú xì lián yè běi.',
  ),
  TextItem(
    title: '《春晓》',
    grade: '一年级下',
    content: '春眠不觉晓，处处闻啼鸟。夜来风雨声，花落知多少。',
    pinyin: 'chūn mián bù jué xiǎo, chù chù wén tí niǎo. yè lái fēng yǔ shēng, huā luò zhī duō shǎo.',
  ),
];

class ReadingPage extends StatefulWidget {
  const ReadingPage({super.key});

  @override
  State<ReadingPage> createState() => _ReadingPageState();
}

class _ReadingPageState extends State<ReadingPage> {
  int _selectedIndex = 0;
  bool _isPlaying = false;

  @override
  Widget build(BuildContext context) {
    final text = chineseTexts[_selectedIndex];
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.chinesePrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '📖 朗读跟读',
          style: TextStyle(
            color: AppColors.chinesePrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 课文选择器
            _buildTextSelector(),
            const SizedBox(height: 20),
            // 课文卡片
            _buildTextCard(text),
            const SizedBox(height: 20),
            // 功能按钮
            _buildActionButtons(),
            const SizedBox(height: 20),
            // TTS提示
            _buildTtsNotice(),
          ],
        ),
      ),
    );
  }

  Widget _buildTextSelector() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: AppColors.chinesePrimary.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: chineseTexts.length,
        itemBuilder: (context, index) {
          final text = chineseTexts[index];
          final isSelected = index == _selectedIndex;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: GestureDetector(
              onTap: () => setState(() => _selectedIndex = index),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.chinesePrimary : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    text.title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : AppColors.chinesePrimary,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTextCard(TextItem text) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.chinesePrimary.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标题
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.chinesePrimary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  text.grade,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.chinesePrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                text.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.chinesePrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 20),
          // 课文内容
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.chineseBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              text.content,
              style: const TextStyle(
                fontSize: 20,
                height: 2,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // 拼音
          ExpansionTile(
            title: const Row(
              children: [
                Text('🔤', style: TextStyle(fontSize: 18)),
                SizedBox(width: 8),
                Text(
                  '显示拼音',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.chinesePrimary.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  text.pinyin,
                  style: TextStyle(
                    fontSize: 14,
                    height: 2,
                    color: AppColors.chinesePrimary.withOpacity(0.7),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            emoji: '🔊',
            label: '听朗读',
            color: AppColors.chinesePrimary,
            onTap: () {
              setState(() => _isPlaying = true);
              // TTS占位提示
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Row(
                    children: [
                      Icon(Icons.info, color: Colors.white),
                      SizedBox(width: 8),
                      Text('发音功能需接入TTS'),
                    ],
                  ),
                  backgroundColor: AppColors.chinesePrimary,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              );
              Future.delayed(const Duration(seconds: 2), () {
                if (mounted) setState(() => _isPlaying = false);
              });
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildActionButton(
            emoji: '🎤',
            label: '跟读练习',
            color: AppColors.mathPrimary,
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Row(
                    children: [
                      Icon(Icons.info, color: Colors.white),
                      SizedBox(width: 8),
                      Text('跟读功能需接入语音识别'),
                    ],
                  ),
                  backgroundColor: AppColors.mathPrimary,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String emoji,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTtsNotice() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.englishPrimary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.englishPrimary.withOpacity(0.3)),
      ),
      child: const Row(
        children: [
          Icon(Icons.lightbulb_outline, color: AppColors.englishPrimary),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              '💡 提示：完整朗读功能需要接入科大讯飞TTS语音合成服务',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
