// 公共组件

import 'package:flutter/material.dart';
import '../utils/constants.dart';

// 进度条组件
class ProgressBar extends StatelessWidget {
  final double progress;
  final double height;
  final Color backgroundColor;
  final Color foregroundColor;
  final String? label;

  const ProgressBar({
    super.key,
    required this.progress,
    this.height = 12,
    this.backgroundColor = const Color(0xFFE9D5FF),
    this.foregroundColor = AppColors.primary,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: AppTextStyles.cardSubtitle,
          ),
          const SizedBox(height: 4),
        ],
        Container(
          height: height,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(height / 2),
          ),
          child: Stack(
            children: [
              AnimatedContainer(
                duration: AppDurations.normal,
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [foregroundColor, foregroundColor.withOpacity(0.8)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(height / 2),
                ),
                width: MediaQuery.of(context).size.width * 0.8 * progress.clamp(0.0, 1.0),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// 主题卡片组件
class ThemeCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Color primaryColor;
  final Color bgColor;
  final VoidCallback onTap;
  final double? progress;

  const ThemeCard({
    super.key,
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.primaryColor,
    required this.bgColor,
    required this.onTap,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: cardDecoration(primaryColor, bgColor),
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
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.cardTitle.copyWith(
                          color: primaryColor,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: AppTextStyles.cardSubtitle,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: primaryColor.withOpacity(0.5),
                ),
              ],
            ),
            if (progress != null) ...[
              const SizedBox(height: AppSpacing.md),
              ProgressBar(
                progress: progress!,
                foregroundColor: primaryColor,
                backgroundColor: primaryColor.withOpacity(0.1),
                height: 8,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// 游戏卡片组件
class GameCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String? subtitle;
  final Color color;
  final VoidCallback? onTap;
  final bool isLarge;

  const GameCard({
    super.key,
    required this.emoji,
    required this.title,
    this.subtitle,
    required this.color,
    this.onTap,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              emoji,
              style: TextStyle(
                fontSize: isLarge ? 48 : 36,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              title,
              style: TextStyle(
                fontSize: isLarge ? 18 : 14,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 2),
              Text(
                subtitle!,
                style: TextStyle(
                  fontSize: 12,
                  color: color.withOpacity(0.7),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// 发音按钮组件
class SoundButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color color;
  final bool isPlaying;

  const SoundButton({
    super.key,
    required this.text,
    required this.onTap,
    this.color = AppColors.primary,
    this.isPlaying = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: isPlaying ? color : color.withOpacity(0.15),
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 3),
          boxShadow: isPlaying
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.4),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Icon(
            isPlaying ? Icons.volume_up : Icons.play_arrow,
            size: 40,
            color: isPlaying ? Colors.white : color,
          ),
        ),
      ),
    );
  }
}

// 结果反馈组件
class ResultFeedback extends StatefulWidget {
  final bool isCorrect;
  final VoidCallback? onComplete;

  const ResultFeedback({
    super.key,
    required this.isCorrect,
    this.onComplete,
  });

  @override
  State<ResultFeedback> createState() => _ResultFeedbackState();
}

class _ResultFeedbackState extends State<ResultFeedback>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );

    _opacityAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.7, 1.0),
      ),
    );

    _controller.forward().then((_) {
      widget.onComplete?.call();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacityAnimation.value,
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: widget.isCorrect
                    ? Colors.green.withOpacity(0.9)
                    : Colors.red.withOpacity(0.9),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: (widget.isCorrect ? Colors.green : Colors.red)
                        .withOpacity(0.5),
                    blurRadius: 30,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    widget.isCorrect ? Icons.check : Icons.close,
                    size: 60,
                    color: Colors.white,
                  ),
                  Text(
                    widget.isCorrect ? '正确！' : '错误',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// 空状态组件
class EmptyState extends StatelessWidget {
  final String emoji;
  final String title;
  final String? subtitle;

  const EmptyState({
    super.key,
    required this.emoji,
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 64),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            title,
            style: AppTextStyles.cardTitle,
          ),
          if (subtitle != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              subtitle!,
              style: AppTextStyles.cardSubtitle,
            ),
          ],
        ],
      ),
    );
  }
}
