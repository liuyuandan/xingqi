// 拼音字母数据模型
class PinyinItem {
  final String letter;
  final String name;
  final String? exampleWord;
  final String? examplePinyin;

  const PinyinItem({
    required this.letter,
    required this.name,
    this.exampleWord,
    this.examplePinyin,
  });
}

// 声母列表
const List<PinyinItem> shengmu = [
  PinyinItem(letter: 'b', name: 'bō', exampleWord: '爸爸', examplePinyin: 'bà ba'),
  PinyinItem(letter: 'p', name: 'pō', exampleWord: '婆婆', examplePinyin: 'pó po'),
  PinyinItem(letter: 'm', name: 'mō', exampleWord: '妈妈', examplePinyin: 'mā ma'),
  PinyinItem(letter: 'f', name: 'fō', exampleWord: '飞机', examplePinyin: 'fēi jī'),
  PinyinItem(letter: 'd', name: 'dē', exampleWord: '弟弟', examplePinyin: 'dì di'),
  PinyinItem(letter: 't', name: 'tē', exampleWord: '天空', examplePinyin: 'tiān kōng'),
  PinyinItem(letter: 'n', name: 'nē', exampleWord: '奶牛', examplePinyin: 'nǎi niú'),
  PinyinItem(letter: 'l', name: 'lē', exampleWord: '萝卜', examplePinyin: 'luó bo'),
  PinyinItem(letter: 'g', name: 'gē', exampleWord: '哥哥', examplePinyin: 'gē ge'),
  PinyinItem(letter: 'k', name: 'kē', exampleWord: '可可', examplePinyin: 'kě kě'),
  PinyinItem(letter: 'h', name: 'hē', exampleWord: '喝水', examplePinyin: 'hē shuǐ'),
  PinyinItem(letter: 'j', name: 'jī', exampleWord: '公鸡', examplePinyin: 'gōng jī'),
  PinyinItem(letter: 'q', name: 'qī', exampleWord: '汽车', examplePinyin: 'qì chē'),
  PinyinItem(letter: 'x', name: 'xī', exampleWord: '西瓜', examplePinyin: 'xī guā'),
  PinyinItem(letter: 'zh', name: 'zhī', exampleWord: '知识', examplePinyin: 'zhī shi'),
  PinyinItem(letter: 'ch', name: 'chī', exampleWord: '吃饭', examplePinyin: 'chī fàn'),
  PinyinItem(letter: 'sh', name: 'shī', exampleWord: '老师', examplePinyin: 'lǎo shī'),
  PinyinItem(letter: 'r', name: 'rì', exampleWord: '日出', examplePinyin: 'rì chū'),
  PinyinItem(letter: 'z', name: 'zē', exampleWord: '写字', examplePinyin: 'xiě zì'),
  PinyinItem(letter: 'c', name: 'cē', exampleWord: '翠绿', examplePinyin: 'cuì lǜ'),
  PinyinItem(letter: 's', name: 'sī', exampleWord: '撕纸', examplePinyin: 'sī zhǐ'),
  PinyinItem(letter: 'y', name: 'yī', exampleWord: '医生', examplePinyin: 'yī shēng'),
  PinyinItem(letter: 'w', name: 'wō', exampleWord: '我们', examplePinyin: 'wǒ men'),
];

// 单韵母
const List<PinyinItem> danYunmu = [
  PinyinItem(letter: 'a', name: 'a', exampleWord: '阿姨', examplePinyin: 'ā yí'),
  PinyinItem(letter: 'o', name: 'o', exampleWord: '哦', examplePinyin: 'ó'),
  PinyinItem(letter: 'e', name: 'e', exampleWord: '鹅', examplePinyin: 'é'),
  PinyinItem(letter: 'i', name: 'i', exampleWord: '衣服', examplePinyin: 'yī fu'),
  PinyinItem(letter: 'u', name: 'u', exampleWord: '乌鸦', examplePinyin: 'wū yā'),
  PinyinItem(letter: 'ü', name: 'ü', exampleWord: '小鱼', examplePinyin: 'xiǎo yú'),
];

// 复韵母
const List<PinyinItem> fuYunmu = [
  PinyinItem(letter: 'ai', name: 'ai', exampleWord: '爱', examplePinyin: 'ài'),
  PinyinItem(letter: 'ei', name: 'ei', exampleWord: '飞机', examplePinyin: 'fēi jī'),
  PinyinItem(letter: 'ao', name: 'ao', exampleWord: '奥利奥', examplePinyin: 'ào lì ào'),
  PinyinItem(letter: 'ou', name: 'ou', exampleWord: '海鸥', examplePinyin: 'hǎi ōu'),
  PinyinItem(letter: 'ie', name: 'ie', exampleWord: '树叶', examplePinyin: 'shù yè'),
  PinyinItem(letter: 'üe', name: 'üe', exampleWord: '月亮', examplePinyin: 'yuè liang'),
  PinyinItem(letter: 'er', name: 'er', exampleWord: '儿童', examplePinyin: 'ér tóng'),
  PinyinItem(letter: 'an', name: 'an', exampleWord: '安全', examplePinyin: 'ān quán'),
  PinyinItem(letter: 'en', name: 'en', exampleWord: '嗯', examplePinyin: 'ń'),
  PinyinItem(letter: 'in', name: 'in', exampleWord: '音乐', examplePinyin: 'yīn yuè'),
  PinyinItem(letter: 'un', name: 'un', exampleWord: '云朵', examplePinyin: 'yún duǒ'),
  PinyinItem(letter: 'ün', name: 'ün', exampleWord: '军训', examplePinyin: 'jūn xùn'),
];

// 整体认读音节
const List<PinyinItem> zhengti = [
  PinyinItem(letter: 'zhi', name: 'zhi'),
  PinyinItem(letter: 'chi', name: 'chi'),
  PinyinItem(letter: 'shi', name: 'shi'),
  PinyinItem(letter: 'ri', name: 'ri'),
  PinyinItem(letter: 'zi', name: 'zi'),
  PinyinItem(letter: 'ci', name: 'ci'),
  PinyinItem(letter: 'si', name: 'si'),
  PinyinItem(letter: 'yi', name: 'yi'),
  PinyinItem(letter: 'wu', name: 'wu'),
  PinyinItem(letter: 'yu', name: 'yu'),
  PinyinItem(letter: 'ye', name: 'ye'),
  PinyinItem(letter: 'yue', name: 'yue'),
  PinyinItem(letter: 'yuan', name: 'yuan'),
  PinyinItem(letter: 'yin', name: 'yin'),
  PinyinItem(letter: 'yun', name: 'yun'),
  PinyinItem(letter: 'ying', name: 'ying'),
];
