import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import 'alphabet_page.dart';
import 'vocabulary_page.dart';
import 'sentence_page.dart';

class EnglishMenuPage extends StatelessWidget {
  const EnglishMenuPage({super.key});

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
                      title: '字母乐园',
                      subtitle: '26个字母·大小写·发音',
                      color: AppColors.englishPrimary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AlphabetPage()),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _buildMenuCard(
                      context,
                      emoji: '📝',
                      title: '单词卡片',
                      subtitle: '主题词汇·图片记忆',
                      color: AppColors.chinesePrimary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const VocabularyPage()),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _buildMenuCard(
                      context,
                      emoji: '💬',
                      title: '句型练习',
                      subtitle: '日常对话·角色扮演',
                      color: AppColors.mathPrimary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SentencePage()),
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
            AppColors.englishPrimary.withOpacity(0.2),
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
                icon: const Icon(Icons.arrow_back_rounded, color: AppColors.englishPrimary),
                onPressed: () => Navigator.pop(context),
              ),
              const Expanded(
                child: Text(
                  '🌍 英语星球',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.englishPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 48),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.englishBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '快乐学英语，世界小公民！',
              style: TextStyle(
                color: AppColors.englishPrimary,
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
