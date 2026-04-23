// 徽章和奖励数据模型

class Badge {
  final String id;
  final String name;
  final String emoji;
  final String description;
  final int points;
  final BadgeLevel level;
  final bool isUnlocked;

  const Badge({
    required this.id,
    required this.name,
    required this.emoji,
    required this.description,
    required this.points,
    required this.level,
    this.isUnlocked = false,
  });

  Badge copyWith({bool? isUnlocked}) {
    return Badge(
      id: id,
      name: name,
      emoji: emoji,
      description: description,
      points: points,
      level: level,
      isUnlocked: isUnlocked ?? this.isUnlocked,
    );
  }
}

enum BadgeLevel {
  primary,  // 初级
  intermediate,  // 中级
  advanced,  // 高级
}

String getBadgeLevelName(BadgeLevel level) {
  switch (level) {
    case BadgeLevel.primary:
      return '初级徽章';
    case BadgeLevel.intermediate:
      return '中级徽章';
    case BadgeLevel.advanced:
      return '高级徽章';
  }
}

// 初级徽章
const List<Badge> primaryBadges = [
  Badge(
    id: 'pinyin_master',
    name: '拼音小达人',
    emoji: '🔤',
    description: '学会所有声母和韵母',
    points: 50,
    level: BadgeLevel.primary,
  ),
  Badge(
    id: 'hanzi_master',
    name: '识字小能手',
    emoji: '✍️',
    description: '认识100个汉字',
    points: 50,
    level: BadgeLevel.primary,
  ),
  Badge(
    id: 'math_genius',
    name: '口算小天才',
    emoji: '🧮',
    description: '完成50道口算题',
    points: 50,
    level: BadgeLevel.primary,
  ),
  Badge(
    id: 'abc_learner',
    name: '字母小达人',
    emoji: '🔤',
    description: '学会26个英语字母',
    points: 50,
    level: BadgeLevel.primary,
  ),
  Badge(
    id: 'word_master',
    name: '单词小超人',
    emoji: '📖',
    description: '学会50个英语单词',
    points: 50,
    level: BadgeLevel.primary,
  ),
  Badge(
    id: 'first_step',
    name: '学习第一步',
    emoji: '👣',
    description: '完成第一次学习',
    points: 10,
    level: BadgeLevel.primary,
  ),
  Badge(
    id: 'early_bird',
    name: '早起鸟儿',
    emoji: '🐦',
    description: '每天第一个开始学习',
    points: 30,
    level: BadgeLevel.primary,
  ),
  Badge(
    id: 'perfect_score',
    name: '满分小达人',
    emoji: '💯',
    description: '练习获得满分',
    points: 30,
    level: BadgeLevel.primary,
  ),
];

// 中级徽章
const List<Badge> intermediateBadges = [
  Badge(
    id: 'chinese_star',
    name: '语文之星',
    emoji: '⭐',
    description: '语文板块学习时长超过1小时',
    points: 100,
    level: BadgeLevel.intermediate,
  ),
  Badge(
    id: 'math_star',
    name: '数学之星',
    emoji: '🌟',
    description: '数学板块学习时长超过1小时',
    points: 100,
    level: BadgeLevel.intermediate,
  ),
  Badge(
    id: 'english_star',
    name: '英语之星',
    emoji: '✨',
    description: '英语板块学习时长超过1小时',
    points: 100,
    level: BadgeLevel.intermediate,
  ),
  Badge(
    id: 'reading_expert',
    name: '阅读小专家',
    emoji: '📚',
    description: '完成10篇课文跟读',
    points: 80,
    level: BadgeLevel.intermediate,
  ),
  Badge(
    id: 'multiplication_master',
    name: '乘法小博士',
    emoji: '🎓',
    description: '背完乘法口诀表',
    points: 80,
    level: BadgeLevel.intermediate,
  ),
  Badge(
    id: 'week_streak',
    name: '坚持一周',
    emoji: '🏃',
    description: '连续学习7天',
    points: 100,
    level: BadgeLevel.intermediate,
  ),
];

// 高级徽章
const List<Badge> advancedBadges = [
  Badge(
    id: 'scholar',
    name: '全能小博士',
    emoji: '🎓',
    description: '完成语数英所有基础学习',
    points: 200,
    level: BadgeLevel.advanced,
  ),
  Badge(
    id: 'champion',
    name: '学习小冠军',
    emoji: '🏆',
    description: '获得所有初级和中级徽章',
    points: 300,
    level: BadgeLevel.advanced,
  ),
  Badge(
    id: 'master_scholar',
    name: '学霸',
    emoji: '👑',
    description: '累计学习超过10小时',
    points: 200,
    level: BadgeLevel.advanced,
  ),
  Badge(
    id: 'perfect_month',
    name: '完美月份',
    emoji: '🌈',
    description: '连续30天每天学习',
    points: 500,
    level: BadgeLevel.advanced,
  ),
  Badge(
    id: 'legend',
    name: '学习传奇',
    emoji: '🌟',
    description: '累计获得1000积分',
    points: 500,
    level: BadgeLevel.advanced,
  ),
];

// 获取所有徽章
List<Badge> getAllBadges() {
  return [...primaryBadges, ...intermediateBadges, ...advancedBadges];
}

// 学习报告数据
class LearningReport {
  final int todayMinutes;
  final int totalExercises;
  final double accuracy;
  final Map<String, int> subjectTime;  // 各学科学习时间(分钟)
  final List<String> weakPoints;
  final int totalPoints;
  final int currentStreak;

  const LearningReport({
    required this.todayMinutes,
    required this.totalExercises,
    required this.accuracy,
    required this.subjectTime,
    required this.weakPoints,
    required this.totalPoints,
    required this.currentStreak,
  });
}

// 模拟数据
LearningReport getMockReport() {
  return const LearningReport(
    todayMinutes: 25,
    totalExercises: 156,
    accuracy: 0.85,
    subjectTime: {
      '语文': 45,
      '数学': 30,
      '英语': 25,
    },
    weakPoints: ['声母zh/ch/sh区分', '20以内退位减法'],
    totalPoints: 580,
    currentStreak: 5,
  );
}
