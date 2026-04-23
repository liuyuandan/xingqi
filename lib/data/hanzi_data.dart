// 汉字学习数据模型
class HanziItem {
  final String character;
  final String pinyin;
  final String strokeCount;
  final String word;
  final String wordPinyin;
  final int grade;

  const HanziItem({
    required this.character,
    required this.pinyin,
    required this.strokeCount,
    required this.word,
    required this.wordPinyin,
    required this.grade,
  });
}

// 一年级上学期汉字
const List<HanziItem> gradeOneFirst = [
  HanziItem(character: '一', pinyin: 'yī', strokeCount: '1画', word: '一个', wordPinyin: 'yī gè', grade: 1),
  HanziItem(character: '二', pinyin: 'èr', strokeCount: '2画', word: '二月', wordPinyin: 'èr yuè', grade: 1),
  HanziItem(character: '三', pinyin: 'sān', strokeCount: '3画', word: '三个', wordPinyin: 'sān gè', grade: 1),
  HanziItem(character: '十', pinyin: 'shí', strokeCount: '2画', word: '十月', wordPinyin: 'shí yuè', grade: 1),
  HanziItem(character: '口', pinyin: 'kǒu', strokeCount: '3画', word: '口水', wordPinyin: 'kǒu shuǐ', grade: 1),
  HanziItem(character: '目', pinyin: 'mù', strokeCount: '5画', word: '目光', wordPinyin: 'mù guāng', grade: 1),
  HanziItem(character: '耳', pinyin: 'ěr', strokeCount: '6画', word: '耳朵', wordPinyin: 'ěr duo', grade: 1),
  HanziItem(character: '手', pinyin: 'shǒu', strokeCount: '4画', word: '手指', wordPinyin: 'shǒu zhǐ', grade: 1),
  HanziItem(character: '足', pinyin: 'zú', strokeCount: '7画', word: '足球', wordPinyin: 'zú qiú', grade: 1),
  HanziItem(character: '日', pinyin: 'rì', strokeCount: '4画', word: '日出', wordPinyin: 'rì chū', grade: 1),
  HanziItem(character: '月', pinyin: 'yuè', strokeCount: '4画', word: '月亮', wordPinyin: 'yuè liang', grade: 1),
  HanziItem(character: '水', pinyin: 'shuǐ', strokeCount: '4画', word: '水果', wordPinyin: 'shuǐ guǒ', grade: 1),
  HanziItem(character: '火', pinyin: 'huǒ', strokeCount: '4画', word: '火车', wordPinyin: 'huǒ chē', grade: 1),
  HanziItem(character: '山', pinyin: 'shān', strokeCount: '3画', word: '高山', wordPinyin: 'gāo shān', grade: 1),
  HanziItem(character: '石', pinyin: 'shí', strokeCount: '5画', word: '石头', wordPinyin: 'shí tou', grade: 1),
  HanziItem(character: '田', pinyin: 'tián', strokeCount: '5画', word: '田地', wordPinyin: 'tián dì', grade: 1),
  HanziItem(character: '木', pinyin: 'mù', strokeCount: '4画', word: '树木', wordPinyin: 'shù mù', grade: 1),
  HanziItem(character: '林', pinyin: 'lín', strokeCount: '8画', word: '森林', wordPinyin: 'sēn lín', grade: 1),
  HanziItem(character: '森', pinyin: 'sēn', strokeCount: '12画', word: '森林', wordPinyin: 'sēn lín', grade: 1),
  HanziItem(character: '人', pinyin: 'rén', strokeCount: '2画', word: '人们', wordPinyin: 'rén men', grade: 1),
  HanziItem(character: '大', pinyin: 'dà', strokeCount: '3画', word: '大家', wordPinyin: 'dà jiā', grade: 1),
  HanziItem(character: '小', pinyin: 'xiǎo', strokeCount: '3画', word: '小孩', wordPinyin: 'xiǎo hái', grade: 1),
  HanziItem(character: '中', pinyin: 'zhōng', strokeCount: '4画', word: '中国', wordPinyin: 'zhōng guó', grade: 1),
  HanziItem(character: '国', pinyin: 'guó', strokeCount: '8画', word: '中国', wordPinyin: 'zhōng guó', grade: 1),
  HanziItem(character: '天', pinyin: 'tiān', strokeCount: '4画', word: '天空', wordPinyin: 'tiān kōng', grade: 1),
  HanziItem(character: '上', pinyin: 'shàng', strokeCount: '3画', word: '上面', wordPinyin: 'shàng miàn', grade: 1),
  HanziItem(character: '下', pinyin: 'xià', strokeCount: '3画', word: '下面', wordPinyin: 'xià miàn', grade: 1),
  HanziItem(character: '左', pinyin: 'zuǒ', strokeCount: '5画', word: '左边', wordPinyin: 'zuǒ biān', grade: 1),
  HanziItem(character: '右', pinyin: 'yòu', strokeCount: '5画', word: '右边', wordPinyin: 'yòu biān', grade: 1),
  HanziItem(character: '马', pinyin: 'mǎ', strokeCount: '3画', word: '小马', wordPinyin: 'xiǎo mǎ', grade: 1),
];

// 一年级下学期汉字
const List<HanziItem> gradeOneSecond = [
  HanziItem(character: '爸', pinyin: 'bà', strokeCount: '8画', word: '爸爸', wordPinyin: 'bà ba', grade: 1),
  HanziItem(character: '妈', pinyin: 'mā', strokeCount: '6画', word: '妈妈', wordPinyin: 'mā ma', grade: 1),
  HanziItem(character: '爷', pinyin: 'yé', strokeCount: '6画', word: '爷爷', wordPinyin: 'yé ye', grade: 1),
  HanziItem(character: '奶', pinyin: 'nǎi', strokeCount: '5画', word: '奶奶', wordPinyin: 'nǎi nai', grade: 1),
  HanziItem(character: '哥', pinyin: 'gē', strokeCount: '10画', word: '哥哥', wordPinyin: 'gē ge', grade: 1),
  HanziItem(character: '姐', pinyin: 'jiě', strokeCount: '8画', word: '姐姐', wordPinyin: 'jiě jie', grade: 1),
  HanziItem(character: '弟', pinyin: 'dì', strokeCount: '7画', word: '弟弟', wordPinyin: 'dì di', grade: 1),
  HanziItem(character: '妹', pinyin: 'mèi', strokeCount: '8画', word: '妹妹', wordPinyin: 'mèi mei', grade: 1),
  HanziItem(character: '白', pinyin: 'bái', strokeCount: '5画', word: '白色', wordPinyin: 'bái sè', grade: 1),
  HanziItem(character: '黑', pinyin: 'hēi', strokeCount: '12画', word: '黑色', wordPinyin: 'hēi sè', grade: 1),
  HanziItem(character: '红', pinyin: 'hóng', strokeCount: '6画', word: '红色', wordPinyin: 'hóng sè', grade: 1),
  HanziItem(character: '黄', pinyin: 'huáng', strokeCount: '11画', word: '黄色', wordPinyin: 'huáng sè', grade: 1),
  HanziItem(character: '蓝', pinyin: 'lán', strokeCount: '13画', word: '蓝色', wordPinyin: 'lán sè', grade: 1),
  HanziItem(character: '绿', pinyin: 'lǜ', strokeCount: '11画', word: '绿色', wordPinyin: 'lǜ sè', grade: 1),
  HanziItem(character: '青', pinyin: 'qīng', strokeCount: '8画', word: '青色', wordPinyin: 'qīng sè', grade: 1),
  HanziItem(character: '花', pinyin: 'huā', strokeCount: '7画', word: '花朵', wordPinyin: 'huā duǒ', grade: 1),
  HanziItem(character: '草', pinyin: 'cǎo', strokeCount: '9画', word: '小草', wordPinyin: 'xiǎo cǎo', grade: 1),
  HanziItem(character: '虫', pinyin: 'chóng', strokeCount: '6画', word: '虫子', wordPinyin: 'chóng zi', grade: 1),
  HanziItem(character: '鸟', pinyin: 'niǎo', strokeCount: '5画', word: '小鸟', wordPinyin: 'xiǎo niǎo', grade: 1),
  HanziItem(character: '鱼', pinyin: 'yú', strokeCount: '8画', word: '金鱼', wordPinyin: 'jīn yú', grade: 1),
];

// 获取所有年级数据
Map<String, List<HanziItem>> getAllHanziData() {
  return {
    '一年级上': gradeOneFirst,
    '一年级下': gradeOneSecond,
  };
}
