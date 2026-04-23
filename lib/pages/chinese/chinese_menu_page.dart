import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../pinyin_page.dart';
import '../hanzi_page.dart';
import 'reading_page.dart';
import 'writing_page.dart';

class ChineseMenuPage extends StatelessWidget {
  const ChineseMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // 顶部区域
            _buildHeader(context),
            // 功能列表
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  children: [
                    _buildMenuCard(
                      context,
                      emoji: '🔤',
                      title: '拼音学堂',
                      subtitle: '声母·韵母·拼读·声调',
                      color: AppColors.chinesePrimary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const PinyinPage()),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _buildMenuCard(
                      context,
                      emoji: '✍️',
                      title: '识字闯关',
                      subtitle: '看图识字·笔顺动画·组词',
                      color: AppColors.mathPrimary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const HanziPage()),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _buildMenuCard(
                      context,
                      emoji: '📖',
                      title: '朗读跟读',
                      subtitle: '课文朗读·跟读练习',
                      color: AppColors.englishPrimary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ReadingPage()),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _buildMenuCard(
                      context,
                      emoji: '📝',
                      title: '写字练习',
                      subtitle: '笔顺示范·描红·自由写',
                      color: AppColors.rewardPrimary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const WritingPage()),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.chinesePrimary.withOpacity(0.2),
            AppColors.background,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_rounded, color: AppColors.chinesePrimary),
                onPressed: () => Navigator.pop(context),
              ),
              const Expanded(
                child: Text(
                  '📚 语文乐园',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.chinesePrimary,
                  ),
                ),
              ),
              const SizedBox(width: 48), // 占位
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.chineseBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '快乐学语文，认识更多汉字！',
              style: TextStyle(
                color: AppColors.chinesePrimary,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String emoji,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: cardDecoration(color, color.withOpacity(0.1)),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: iconDecoration(color),
              child: Center(
                child: Text(
                  emoji,
                  style: const TextStyle(fontSize: 32),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: color.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: color.withOpacity(0.5),
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}
