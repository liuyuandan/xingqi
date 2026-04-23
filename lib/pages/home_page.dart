import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'chinese/chinese_menu_page.dart';
import 'math/math_menu_page.dart';
import 'english/english_menu_page.dart';
import 'reward/reward_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  
  // 模拟学习进度数据
  double _chineseProgress = 0.65;
  double _mathProgress = 0.40;
  double _englishProgress = 0.25;
  double _totalProgress = 0.43;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            children: [
              // 顶部标题区域
              _buildHeader(),
              // 功能板块区域
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: Column(
                    children: [
                      const SizedBox(height: AppSpacing.sm),
                      // 四大板块卡片
                      _buildMainCards(context),
                      const SizedBox(height: AppSpacing.lg),
                      // 今日学习总进度
                      _buildTotalProgress(),
                      const SizedBox(height: AppSpacing.lg),
                    ],
                  ),
                ),
              ),
              // 底部装饰
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          // 星星装饰
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildStarIcon(),
              const SizedBox(width: 10),
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Color(0xFF6B5B95), Color(0xFF9B8FC7)],
                ).createShader(bounds),
                child: const Text(
                  '✨ 星启 ✨',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 4,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              _buildStarIcon(),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            '快乐学习 智慧成长',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStarIcon() {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFD700).withOpacity(0.5),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }

  Widget _buildMainCards(BuildContext context) {
    return Column(
      children: [
        // 第一行：语文 + 数学
        Row(
          children: [
            Expanded(child: _buildThemeCard(
              context,
              emoji: '📚',
              title: '语文乐园',
              subtitle: '拼音·识字·阅读',
              primaryColor: AppColors.chinesePrimary,
              bgColor: AppColors.chineseBg,
              progress: _chineseProgress,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ChineseMenuPage()),
              ),
            )),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: _buildThemeCard(
              context,
              emoji: '🔢',
              title: '数学王国',
              subtitle: '数数·口算·图形',
              primaryColor: AppColors.mathPrimary,
              bgColor: AppColors.mathBg,
              progress: _mathProgress,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MathMenuPage()),
              ),
            )),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        // 第二行：英语 + 奖励
        Row(
          children: [
            Expanded(child: _buildThemeCard(
              context,
              emoji: '🌍',
              title: '英语星球',
              subtitle: '字母·单词·句型',
              primaryColor: AppColors.englishPrimary,
              bgColor: AppColors.englishBg,
              progress: _englishProgress,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EnglishMenuPage()),
              ),
            )),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: _buildThemeCard(
              context,
              emoji: '🎁',
              title: '奖励中心',
              subtitle: '积分·徽章·报告',
              primaryColor: AppColors.rewardPrimary,
              bgColor: AppColors.rewardBg,
              progress: null,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RewardPage()),
              ),
            )),
          ],
        ),
      ],
    );
  }

  Widget _buildThemeCard(
    BuildContext context, {
    required String emoji,
    required String title,
    required String subtitle,
    required Color primaryColor,
    required Color bgColor,
    double? progress,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 150,
        decoration: cardDecoration(primaryColor, bgColor),
        child: Stack(
          children: [
            // 装饰圆
            Positioned(
              right: -20,
              top: -20,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            // 内容
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: iconDecoration(primaryColor),
                        child: Center(
                          child: Text(
                            emoji,
                            style: const TextStyle(fontSize: 28),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.chevron_right,
                        color: primaryColor.withOpacity(0.5),
                        size: 28,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    title,
                    style: AppTextStyles.cardTitle.copyWith(
                      color: primaryColor,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: AppTextStyles.cardSubtitle.copyWith(
                      fontSize: 12,
                    ),
                  ),
                  const Spacer(),
                  if (progress != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: primaryColor.withOpacity(0.1),
                        valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                        minHeight: 6,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 10,
                        color: primaryColor.withOpacity(0.7),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalProgress() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                '📊',
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(width: AppSpacing.sm),
              const Text(
                '今日学习进度',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              Text(
                '${(_totalProgress * 100).toInt()}%',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: _totalProgress,
              backgroundColor: AppColors.primaryLight,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 12,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildProgressChip('📚 语文', _chineseProgress, AppColors.chinesePrimary),
              _buildProgressChip('🔢 数学', _mathProgress, AppColors.mathPrimary),
              _buildProgressChip('🌍 英语', _englishProgress, AppColors.englishPrimary),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressChip(String label, double progress, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: color,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '${(progress * 100).toInt()}%',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildFooterDot(AppColors.chinesePrimary),
          const SizedBox(width: 8),
          _buildFooterDot(AppColors.mathPrimary),
          const SizedBox(width: 8),
          _buildFooterDot(AppColors.englishPrimary),
          const SizedBox(width: 8),
          _buildFooterDot(AppColors.rewardPrimary),
        ],
      ),
    );
  }

  Widget _buildFooterDot(Color color) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
