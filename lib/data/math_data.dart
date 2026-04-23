// 数学学习数据模型

// 数字认识数据
class NumberItem {
  final int number;
  final String pinyin;
  final String image;
  final List<String> examples;

  const NumberItem({
    required this.number,
    required this.pinyin,
    required this.image,
    required this.examples,
  });
}

// 一年级数字认识
const List<NumberItem> gradeOneNumbers = [
  NumberItem(number: 1, pinyin: 'yī', image: '🍎', examples: ['一个苹果', '一只手']),
  NumberItem(number: 2, pinyin: 'èr', image: '🦢', examples: ['两只鸟', '二年级']),
  NumberItem(number: 3, pinyin: 'sān', image: '⭐', examples: ['三颗星', '三月']),
  NumberItem(number: 4, pinyin: 'sì', image: '🌸', examples: ['四朵花', '四个角']),
  NumberItem(number: 5, pinyin: 'wǔ', image: '🌈', examples: ['五只手', '五颜六色']),
  NumberItem(number: 6, pinyin: 'liù', image: '🐝', examples: ['六只蜜蜂', '六月']),
  NumberItem(number: 7, pinyin: 'qī', image: '🌈', examples: ['七彩虹', '七天']),
  NumberItem(number: 8, pinyin: 'bā', image: '🐙', examples: ['八爪鱼', '八方']),
  NumberItem(number: 9, pinyin: 'jiǔ', image: '🍉', examples: ['九个月', '九州']),
  NumberItem(number: 10, pinyin: 'shí', image: '🌹', examples: ['十全十美', '十月']),
];

// 11-20数字
const List<NumberItem> gradeOneTeenNumbers = [
  NumberItem(number: 11, pinyin: 'shí yī', image: '1️⃣1️⃣', examples: ['十一', '十一月']),
  NumberItem(number: 12, pinyin: 'shí èr', image: '1️⃣2️⃣', examples: ['十二', '十二生肖']),
  NumberItem(number: 13, pinyin: 'shí sān', image: '1️⃣3️⃣', examples: ['十三', '十二月']),
  NumberItem(number: 14, pinyin: 'shí sì', image: '1️⃣4️⃣', examples: ['十四', '十四天']),
  NumberItem(number: 15, pinyin: 'shí wǔ', image: '1️⃣5️⃣', examples: ['十五', '月饼']),
  NumberItem(number: 16, pinyin: 'shí liù', image: '1️⃣6️⃣', examples: ['十六', '十六进制']),
  NumberItem(number: 17, pinyin: 'shí qī', image: '1️⃣7️⃣', examples: ['十七', '十七岁']),
  NumberItem(number: 18, pinyin: 'shí bā', image: '1️⃣8️⃣', examples: ['十八', '十八岁']),
  NumberItem(number: 19, pinyin: 'shí jiǔ', image: '1️⃣9️⃣', examples: ['十九', '十九年']),
  NumberItem(number: 20, pinyin: 'èr shí', image: '2️⃣0️⃣', examples: ['二十', '二十分']),
];

// 图形数据
class ShapeItem {
  final String name;
  final String nameEn;
  final String emoji;
  final List<String> examples;
  final String description;

  const ShapeItem({
    required this.name,
    required this.nameEn,
    required this.emoji,
    required this.examples,
    required this.description,
  });
}

// 立体图形
const List<ShapeItem> solidShapes = [
  ShapeItem(
    name: '长方体',
    nameEn: 'Cuboid',
    emoji: '📦',
    examples: ['盒子', '冰箱', '电视'],
    description: '有6个面，都是长方形或正方形',
  ),
  ShapeItem(
    name: '正方体',
    nameEn: 'Cube',
    emoji: '🎲',
    examples: ['魔方', '骰子', '积木'],
    description: '有6个面，都是正方形',
  ),
  ShapeItem(
    name: '圆柱',
    nameEn: 'Cylinder',
    emoji: '🥫',
    examples: ['易拉罐', '水杯', '柱子'],
    description: '上下两个圆面，中间是曲面',
  ),
  ShapeItem(
    name: '球',
    nameEn: 'Sphere',
    emoji: '⚽',
    examples: ['足球', '篮球', '地球'],
    description: '圆的，从任何方向看都是圆',
  ),
];

// 平面图形
const List<ShapeItem> planeShapes = [
  ShapeItem(
    name: '长方形',
    nameEn: 'Rectangle',
    emoji: '📱',
    examples: ['手机屏幕', '门', '窗户'],
    description: '有4条边，对边相等，4个角都是直角',
  ),
  ShapeItem(
    name: '正方形',
    nameEn: 'Square',
    emoji: '🃏',
    examples: ['手帕', '方桌', '方巾'],
    description: '有4条边，边长相等，4个角都是直角',
  ),
  ShapeItem(
    name: '三角形',
    nameEn: 'Triangle',
    emoji: '🔺',
    examples: ['三明治', '三角旗', '屋顶'],
    description: '有3条边，3个角',
  ),
  ShapeItem(
    name: '圆',
    nameEn: 'Circle',
    emoji: '⭕',
    examples: ['钟面', '车轮', '盘子'],
    description: '没有边，圆圆的',
  ),
];

// 乘法口诀数据
class MultiplicationItem {
  final int multiplier;
  final int multiplicand;
  final String formula;
  final String result;

  const MultiplicationItem({
    required this.multiplier,
    required this.multiplicand,
    required this.formula,
    required this.result,
  });
}

const List<MultiplicationItem> multiplicationTable = [
  // 1的乘法
  MultiplicationItem(multiplier: 1, multiplicand: 1, formula: '一一', result: '得一'),
  // 2的乘法
  MultiplicationItem(multiplier: 1, multiplicand: 2, formula: '一二', result: '得二'),
  MultiplicationItem(multiplier: 2, multiplicand: 2, formula: '二二', result: '得四'),
  // 3的乘法
  MultiplicationItem(multiplier: 1, multiplicand: 3, formula: '一三', result: '得三'),
  MultiplicationItem(multiplier: 2, multiplicand: 3, formula: '二三', result: '得六'),
  MultiplicationItem(multiplier: 3, multiplicand: 3, formula: '三三', result: '得九'),
  // 4的乘法
  MultiplicationItem(multiplier: 1, multiplicand: 4, formula: '一四', result: '得四'),
  MultiplicationItem(multiplier: 2, multiplicand: 4, formula: '二四', result: '得八'),
  MultiplicationItem(multiplier: 3, multiplicand: 4, formula: '三四', result: '十二'),
  MultiplicationItem(multiplier: 4, multiplicand: 4, formula: '四四', result: '十六'),
  // 5的乘法
  MultiplicationItem(multiplier: 1, multiplicand: 5, formula: '一五', result: '得五'),
  MultiplicationItem(multiplier: 2, multiplicand: 5, formula: '二五', result: '得一十'),
  MultiplicationItem(multiplier: 3, multiplicand: 5, formula: '三五', result: '十五'),
  MultiplicationItem(multiplier: 4, multiplicand: 5, formula: '四五', result: '二十'),
  MultiplicationItem(multiplier: 5, multiplicand: 5, formula: '五五', result: '二十五'),
  // 6的乘法
  MultiplicationItem(multiplier: 1, multiplicand: 6, formula: '一六', result: '得六'),
  MultiplicationItem(multiplier: 2, multiplicand: 6, formula: '二六', result: '十二'),
  MultiplicationItem(multiplier: 3, multiplicand: 6, formula: '三六', result: '十八'),
  MultiplicationItem(multiplier: 4, multiplicand: 6, formula: '四六', result: '二十四'),
  MultiplicationItem(multiplier: 5, multiplicand: 6, formula: '五六', result: '三十'),
  MultiplicationItem(multiplier: 6, multiplicand: 6, formula: '六六', result: '三十六'),
  // 7的乘法
  MultiplicationItem(multiplier: 1, multiplicand: 7, formula: '一七', result: '得七'),
  MultiplicationItem(multiplier: 2, multiplicand: 7, formula: '二七', result: '十四'),
  MultiplicationItem(multiplier: 3, multiplicand: 7, formula: '三七', result: '二十一'),
  MultiplicationItem(multiplier: 4, multiplicand: 7, formula: '四七', result: '二十八'),
  MultiplicationItem(multiplier: 5, multiplicand: 7, formula: '五七', result: '三十五'),
  MultiplicationItem(multiplier: 6, multiplicand: 7, formula: '六七', result: '四十二'),
  MultiplicationItem(multiplier: 7, multiplicand: 7, formula: '七七', result: '四十九'),
  // 8的乘法
  MultiplicationItem(multiplier: 1, multiplicand: 8, formula: '一八', result: '得八'),
  MultiplicationItem(multiplier: 2, multiplicand: 8, formula: '二八', result: '十六'),
  MultiplicationItem(multiplier: 3, multiplicand: 8, formula: '三八', result: '二十四'),
  MultiplicationItem(multiplier: 4, multiplicand: 8, formula: '四八', result: '三十二'),
  MultiplicationItem(multiplier: 5, multiplicand: 8, formula: '五八', result: '四十'),
  MultiplicationItem(multiplier: 6, multiplicand: 8, formula: '六八', result: '四十八'),
  MultiplicationItem(multiplier: 7, multiplicand: 8, formula: '七八', result: '五十六'),
  MultiplicationItem(multiplier: 8, multiplicand: 8, formula: '八八', result: '六十四'),
  // 9的乘法
  MultiplicationItem(multiplier: 1, multiplicand: 9, formula: '一九', result: '得九'),
  MultiplicationItem(multiplier: 2, multiplicand: 9, formula: '二九', result: '十八'),
  MultiplicationItem(multiplier: 3, multiplicand: 9, formula: '三九', result: '二十七'),
  MultiplicationItem(multiplier: 4, multiplicand: 9, formula: '四九', result: '三十六'),
  MultiplicationItem(multiplier: 5, multiplicand: 9, formula: '五九', result: '四十五'),
  MultiplicationItem(multiplier: 6, multiplicand: 9, formula: '六九', result: '五十四'),
  MultiplicationItem(multiplier: 7, multiplicand: 9, formula: '七九', result: '六十三'),
  MultiplicationItem(multiplier: 8, multiplicand: 9, formula: '八九', result: '七十二'),
  MultiplicationItem(multiplier: 9, multiplicand: 9, formula: '九九', result: '八十一'),
];

// 口算练习题目生成
class CalcProblem {
  final int num1;
  final int num2;
  final String operator;
  final int answer;

  const CalcProblem({
    required this.num1,
    required this.num2,
    required this.operator,
    required this.answer,
  });

  String get display => '$num1 $operator $num2 = ?';
}

// 生成10以内加减法
List<CalcProblem> generateCalcProblems1_10() {
  final problems = <CalcProblem>[];
  for (int i = 0; i < 20; i++) {
    final isAdd = i % 2 == 0;
    if (isAdd) {
      final num1 = (i * 7 + 3) % 10 + 1;
      final num2 = (i * 5 + 2) % (10 - num1) + 1;
      problems.add(CalcProblem(
        num1: num1,
        num2: num2,
        operator: '+',
        answer: num1 + num2,
      ));
    } else {
      final num1 = (i * 3 + 5) % 10 + 2;
      final num2 = (i * 2 + 1) % num1 + 1;
      problems.add(CalcProblem(
        num1: num1,
        num2: num2,
        operator: '-',
        answer: num1 - num2,
      ));
    }
  }
  return problems;
}

// 生成20以内加减法
List<CalcProblem> generateCalcProblems11_20() {
  final problems = <CalcProblem>[];
  for (int i = 0; i < 20; i++) {
    final isAdd = i % 2 == 0;
    if (isAdd) {
      final num1 = (i * 11 + 5) % 15 + 5;
      final num2 = (i * 7 + 3) % (20 - num1) + 1;
      problems.add(CalcProblem(
        num1: num1,
        num2: num2,
        operator: '+',
        answer: num1 + num2,
      ));
    } else {
      final num1 = (i * 4 + 8) % 12 + 8;
      final num2 = (i * 3 + 2) % num1 + 1;
      problems.add(CalcProblem(
        num1: num1,
        num2: num2,
        operator: '-',
        answer: num1 - num2,
      ));
    }
  }
  return problems;
}

// 生成乘法练习
List<CalcProblem> generateMultiplicationProblems() {
  final problems = <CalcProblem>[];
  for (int i = 0; i < 20; i++) {
    final num1 = (i % 9) + 2;
    final num2 = (i * 3 + 2) % 9 + 2;
    if (num1 <= num2) {
      problems.add(CalcProblem(
        num1: num1,
        num2: num2,
        operator: '×',
        answer: num1 * num2,
      ));
    }
  }
  return problems;
}
