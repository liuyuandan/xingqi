// 全局常量配置

import 'package:flutter/material.dart';

// 主题颜色
class AppColors {
  // 主色调
  static const Color primary = Color(0xFF6B5B95);
  static const Color primaryLight = Color(0xFFE9D5FF);
  
  // 语文乐园 - 红色系
  static const Color chinesePrimary = Color(0xFFFF6B6B);
  static const Color chineseBg = Color(0xFFFFE4E4);
  
  // 数学王国 - 青色系
  static const Color mathPrimary = Color(0xFF4ECDC4);
  static const Color mathBg = Color(0xFFE4F9F7);
  
  // 英语星球 - 黄色系
  static const Color englishPrimary = Color(0xFFFFD93D);
  static const Color englishBg = Color(0xFFFFF3BF);
  
  // 奖励中心 - 紫色系
  static const Color rewardPrimary = Color(0xFF6B5B95);
  static const Color rewardBg = Color(0xFFE9D5FF);
  
  // 背景色
  static const Color background = Color(0xFFF8F4FF);
  
  // 文字颜色
  static const Color textPrimary = Color(0xFF2D2D2D);
  static const Color textSecondary = Color(0xFF9B8FC7);
}

// 文字样式
class AppTextStyles {
  static const TextStyle title = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
    letterSpacing: 4,
  );
  
  static const TextStyle subtitle = TextStyle(
    fontSize: 16,
    color: AppColors.textSecondary,
    letterSpacing: 2,
  );
  
  static const TextStyle cardTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle cardSubtitle = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
  );
  
  static const TextStyle button = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}

// 间距
class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

// 圆角
class AppRadius {
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 30;
}

// 阴影
BoxShadow cardShadow(Color color) {
  return BoxShadow(
    color: color.withOpacity(0.3),
    blurRadius: 12,
    offset: const Offset(0, 6),
  );
}

// 卡片装饰
BoxDecoration cardDecoration(Color primaryColor, Color bgColor) {
  return BoxDecoration(
    color: bgColor,
    borderRadius: BorderRadius.circular(AppRadius.lg),
    boxShadow: [cardShadow(primaryColor)],
  );
}

// 图标容器装饰
BoxDecoration iconDecoration(Color color) {
  return BoxDecoration(
    color: Colors.white,
    shape: BoxShape.circle,
    boxShadow: [
      BoxShadow(
        color: color.withOpacity(0.2),
        blurRadius: 8,
        offset: const Offset(0, 4),
      ),
    ],
  );
}

// 渐变色卡片装饰
GradientDecoration gradientCardDecoration(List<Color> colors) {
  return GradientDecoration(
    gradient: LinearGradient(
      colors: colors,
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );
}

class GradientDecoration extends BoxDecoration {
  GradientDecoration({required Gradient gradient})
      : super(
          gradient: gradient,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          boxShadow: [
            BoxShadow(
              color: colors.first.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        );
  
  static const List<Color> colors = [];
}

// 动画时长
class AppDurations {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
}

// 通用动画
class AppAnimations {
  // 答对动画
  static Widget correctAnimation(Widget child) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.8, end: 1.0),
      duration: AppDurations.fast,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: child,
        );
      },
      child: child,
    );
  }
  
  // 答错动画
  static Widget wrongAnimation(Widget child) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1.0, end: 0.95),
      duration: AppDurations.fast,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: child,
        );
      },
      child: child,
    );
  }
}

// 奖励积分常量
class RewardPoints {
  static const int completeExercise = 10;  // 完成练习
  static const int passLevel = 50;  // 通过关卡
  static const int perfectScore = 30;  // 满分
  static const int dailyLogin = 5;  // 每日登录
}
