import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import 'number_page.dart';
import 'calc_page.dart';
import 'shape_page.dart';
import 'multiplication_page.dart';

class MathMenuPage extends StatelessWidget {
  const MathMenuPage({super.key});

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
                      emoji: '🔢',
                      title: '数字认识',
                      subtitle: '1-100·数数·大小比较',
                      color: AppColors.mathPrimary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const NumberPage()),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _buildMenuCard(
                      context,
                      emoji: '🧮',
                      title: '口算训练',
                      subtitle: '加减法·限时挑战',
                      color: AppColors.chinesePrimary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CalcPage()),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _buildMenuCard(
                      context,
                      emoji: '📐',
                      title: '图形世界',
                      subtitle: '认识图形·分类·拼图',
                      color: AppColors.englishPrimary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ShapePage()),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _buildMenuCard(
                      context,
                      emoji: '✖️',
                      title: '乘法口诀',
                      subtitle: '口诀歌·闯关练习',
                      color: AppColors.rewardPrimary,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const MultiplicationPage()),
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
            AppColors.mathPrimary.withOpacity(0.2),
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
                icon: const Icon(Icons.arrow_back_rounded, color: AppColors.mathPrimary),
                onPressed: () => Navigator.pop(context),
              ),
              const Expanded(
                child: Text(
                  '🔢 数学王国',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.mathPrimary,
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
              color: AppColors.mathBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '快乐学数学，聪明小达人！',
              style: TextStyle(
                color: AppColors.mathPrimary,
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
