// 英语学习数据模型

// 字母数据
class AlphabetItem {
  final String letter;
  final String lowercase;
  final String name;
  final String phonic;
  final String? exampleWord;
  final String? exampleEmoji;

  const AlphabetItem({
    required this.letter,
    required this.lowercase,
    required this.name,
    required this.phonic,
    this.exampleWord,
    this.exampleEmoji,
  });
}

const List<AlphabetItem> alphabets = [
  AlphabetItem(letter: 'A', lowercase: 'a', name: 'ei', phonic: '/eɪ/', exampleWord: 'Apple', exampleEmoji: '🍎'),
  AlphabetItem(letter: 'B', lowercase: 'b', name: 'bi', phonic: '/biː/', exampleWord: 'Ball', exampleEmoji: '⚽'),
  AlphabetItem(letter: 'C', lowercase: 'c', name: 'si', phonic: '/siː/', exampleWord: 'Cat', exampleEmoji: '🐱'),
  AlphabetItem(letter: 'D', lowercase: 'd', name: 'di', phonic: '/diː/', exampleWord: 'Dog', exampleEmoji: '🐕'),
  AlphabetItem(letter: 'E', lowercase: 'e', name: 'i', phonic: '/iː/', exampleWord: 'Egg', exampleEmoji: '🥚'),
  AlphabetItem(letter: 'F', lowercase: 'f', name: 'ef', phonic: '/ef/', exampleWord: 'Fish', exampleEmoji: '🐟'),
  AlphabetItem(letter: 'G', lowercase: 'g', name: 'dʒi', phonic: '/dʒiː/', exampleWord: 'Grape', exampleEmoji: '🍇'),
  AlphabetItem(letter: 'H', lowercase: 'h', name: 'eitʃ', phonic: '/eɪtʃ/', exampleWord: 'Hat', exampleEmoji: '🎩'),
  AlphabetItem(letter: 'I', lowercase: 'i', name: 'ai', phonic: '/aɪ/', exampleWord: 'Ice', exampleEmoji: '🧊'),
  AlphabetItem(letter: 'J', lowercase: 'j', name: 'dʒei', phonic: '/dʒeɪ/', exampleWord: 'Juice', exampleEmoji: '🧃'),
  AlphabetItem(letter: 'K', lowercase: 'k', name: 'kei', phonic: '/keɪ/', exampleWord: 'Kite', exampleEmoji: '🪁'),
  AlphabetItem(letter: 'L', lowercase: 'l', name: 'el', phonic: '/el/', exampleWord: 'Lion', exampleEmoji: '🦁'),
  AlphabetItem(letter: 'M', lowercase: 'm', name: 'em', phonic: '/em/', exampleWord: 'Moon', exampleEmoji: '🌙'),
  AlphabetItem(letter: 'N', lowercase: 'n', name: 'en', phonic: '/en/', exampleWord: 'Nest', exampleEmoji: '🪹'),
  AlphabetItem(letter: 'O', lowercase: 'o', name: 'əu', phonic: '/əʊ/', exampleWord: 'Orange', exampleEmoji: '🍊'),
  AlphabetItem(letter: 'P', lowercase: 'p', name: 'pi', phonic: '/piː/', exampleWord: 'Panda', exampleEmoji: '🐼'),
  AlphabetItem(letter: 'Q', lowercase: 'q', name: 'kjuː', phonic: '/kjuː/', exampleWord: 'Queen', exampleEmoji: '👸'),
  AlphabetItem(letter: 'R', lowercase: 'r', name: 'ɑː', phonic: '/ɑː/', exampleWord: 'Rainbow', exampleEmoji: '🌈'),
  AlphabetItem(letter: 'S', lowercase: 's', name: 'es', phonic: '/es/', exampleWord: 'Sun', exampleEmoji: '☀️'),
  AlphabetItem(letter: 'T', lowercase: 't', name: 'tiː', phonic: '/tiː/', exampleWord: 'Tiger', exampleEmoji: '🐯'),
  AlphabetItem(letter: 'U', lowercase: 'u', name: 'juː', phonic: '/juː/', exampleWord: 'Umbrella', exampleEmoji: '☂️'),
  AlphabetItem(letter: 'V', lowercase: 'v', name: 'viː', phonic: '/viː/', exampleWord: 'Violin', exampleEmoji: '🎻'),
  AlphabetItem(letter: 'W', lowercase: 'w', name: 'dʌbljuː', phonic: '/ˈdʌbəljuː/', exampleWord: 'Water', exampleEmoji: '💧'),
  AlphabetItem(letter: 'X', lowercase: 'x', name: 'eks', phonic: '/eks/', exampleWord: 'Fox', exampleEmoji: '🦊'),
  AlphabetItem(letter: 'Y', lowercase: 'y', name: 'wai', phonic: '/waɪ/', exampleWord: 'Year', exampleEmoji: '📅'),
  AlphabetItem(letter: 'Z', lowercase: 'z', name: 'ziː/zed', phonic: '/ziː/', exampleWord: 'Zoo', exampleEmoji: '🦓'),
];

// 单词数据
class WordItem {
  final String word;
  final String chinese;
  final String emoji;
  final String theme;

  const WordItem({
    required this.word,
    required this.chinese,
    required this.emoji,
    required this.theme,
  });
}

// 文具类
const List<WordItem> stationeryWords = [
  WordItem(word: 'book', chinese: '书', emoji: '📚', theme: '文具'),
  WordItem(word: 'ruler', chinese: '尺子', emoji: '📏', theme: '文具'),
  WordItem(word: 'pencil', chinese: '铅笔', emoji: '✏️', theme: '文具'),
  WordItem(word: 'schoolbag', chinese: '书包', emoji: '🎒', theme: '文具'),
  WordItem(word: 'eraser', chinese: '橡皮', emoji: '🧽', theme: '文具'),
  WordItem(word: 'pen', chinese: '钢笔', emoji: '🖊️', theme: '文具'),
  WordItem(word: 'crayon', chinese: '蜡笔', emoji: '🖍️', theme: '文具'),
  WordItem(word: 'bag', chinese: '包', emoji: '👜', theme: '文具'),
];

// 颜色类
const List<WordItem> colorWords = [
  WordItem(word: 'red', chinese: '红色', emoji: '🔴', theme: '颜色'),
  WordItem(word: 'yellow', chinese: '黄色', emoji: '🟡', theme: '颜色'),
  WordItem(word: 'green', chinese: '绿色', emoji: '🟢', theme: '颜色'),
  WordItem(word: 'blue', chinese: '蓝色', emoji: '🔵', theme: '颜色'),
  WordItem(word: 'white', chinese: '白色', emoji: '⚪', theme: '颜色'),
  WordItem(word: 'black', chinese: '黑色', emoji: '⚫', theme: '颜色'),
  WordItem(word: 'orange', chinese: '橙色', emoji: '🟠', theme: '颜色'),
  WordItem(word: 'purple', chinese: '紫色', emoji: '🟣', theme: '颜色'),
];

// 数字类
const List<WordItem> numberWords = [
  WordItem(word: 'one', chinese: '一', emoji: '1️⃣', theme: '数字'),
  WordItem(word: 'two', chinese: '二', emoji: '2️⃣', theme: '数字'),
  WordItem(word: 'three', chinese: '三', emoji: '3️⃣', theme: '数字'),
  WordItem(word: 'four', chinese: '四', emoji: '4️⃣', theme: '数字'),
  WordItem(word: 'five', chinese: '五', emoji: '5️⃣', theme: '数字'),
  WordItem(word: 'six', chinese: '六', emoji: '6️⃣', theme: '数字'),
  WordItem(word: 'seven', chinese: '七', emoji: '7️⃣', theme: '数字'),
  WordItem(word: 'eight', chinese: '八', emoji: '8️⃣', theme: '数字'),
  WordItem(word: 'nine', chinese: '九', emoji: '9️⃣', theme: '数字'),
  WordItem(word: 'ten', chinese: '十', emoji: '🔟', theme: '数字'),
];

// 家庭成员类
const List<WordItem> familyWords = [
  WordItem(word: 'father', chinese: '爸爸', emoji: '👨', theme: '家庭'),
  WordItem(word: 'mother', chinese: '妈妈', emoji: '👩', theme: '家庭'),
  WordItem(word: 'sister', chinese: '姐姐/妹妹', emoji: '👧', theme: '家庭'),
  WordItem(word: 'brother', chinese: '哥哥/弟弟', emoji: '👦', theme: '家庭'),
  WordItem(word: 'grandpa', chinese: '爷爷/姥爷', emoji: '👴', theme: '家庭'),
  WordItem(word: 'grandma', chinese: '奶奶/姥姥', emoji: '👵', theme: '家庭'),
];

// 动物类
const List<WordItem> animalWords = [
  WordItem(word: 'cat', chinese: '猫', emoji: '🐱', theme: '动物'),
  WordItem(word: 'dog', chinese: '狗', emoji: '🐕', theme: '动物'),
  WordItem(word: 'bird', chinese: '鸟', emoji: '🐦', theme: '动物'),
  WordItem(word: 'fish', chinese: '鱼', emoji: '🐟', theme: '动物'),
  WordItem(word: 'rabbit', chinese: '兔子', emoji: '🐰', theme: '动物'),
  WordItem(word: 'panda', chinese: '熊猫', emoji: '🐼', theme: '动物'),
  WordItem(word: 'monkey', chinese: '猴子', emoji: '🐵', theme: '动物'),
  WordItem(word: 'elephant', chinese: '大象', emoji: '🐘', theme: '动物'),
];

// 食物类
const List<WordItem> foodWords = [
  WordItem(word: 'apple', chinese: '苹果', emoji: '🍎', theme: '食物'),
  WordItem(word: 'banana', chinese: '香蕉', emoji: '🍌', theme: '食物'),
  WordItem(word: 'orange', chinese: '橙子', emoji: '🍊', theme: '食物'),
  WordItem(word: 'milk', chinese: '牛奶', emoji: '🥛', theme: '食物'),
  WordItem(word: 'bread', chinese: '面包', emoji: '🍞', theme: '食物'),
  WordItem(word: 'rice', chinese: '米饭', emoji: '🍚', theme: '食物'),
  WordItem(word: 'egg', chinese: '鸡蛋', emoji: '🥚', theme: '食物'),
  WordItem(word: 'noodles', chinese: '面条', emoji: '🍜', theme: '食物'),
];

// 身体部位类
const List<WordItem> bodyWords = [
  WordItem(word: 'face', chinese: '脸', emoji: '😊', theme: '身体'),
  WordItem(word: 'eye', chinese: '眼睛', emoji: '👁️', theme: '身体'),
  WordItem(word: 'ear', chinese: '耳朵', emoji: '👂', theme: '身体'),
  WordItem(word: 'nose', chinese: '鼻子', emoji: '👃', theme: '身体'),
  WordItem(word: 'mouth', chinese: '嘴巴', emoji: '👄', theme: '身体'),
  WordItem(word: 'hand', chinese: '手', emoji: '✋', theme: '身体'),
];

// 句型数据
class SentenceItem {
  final String sentence;
  final String chinese;
  final String type;
  final List<String> variations;

  const SentenceItem({
    required this.sentence,
    required this.chinese,
    required this.type,
    required this.variations,
  });
}

const List<SentenceItem> sentences = [
  SentenceItem(
    sentence: "What's your name?",
    chinese: '你叫什么名字？',
    type: '问候',
    variations: ["My name is ___.", "I'm ___."],
  ),
  SentenceItem(
    sentence: "How old are you?",
    chinese: '你几岁了？',
    type: '年龄',
    variations: ["I'm ___ years old.", "I'm ___."],
  ),
  SentenceItem(
    sentence: "What color is it?",
    chinese: '它是什么颜色？',
    type: '颜色',
    variations: ["It's red.", "It's blue.", "It's green."],
  ),
  SentenceItem(
    sentence: "How many ___?",
    chinese: '有多少___？',
    type: '数量',
    variations: ["There are ___.", "There is one ___."],
  ),
  SentenceItem(
    sentence: "I like ___.",
    chinese: '我喜欢___。',
    type: '爱好',
    variations: ["I like apples.", "I like dogs.", "I like swimming."],
  ),
  SentenceItem(
    sentence: "Can you ___?",
    chinese: '你会___吗？',
    type: '能力',
    variations: ["Yes, I can.", "No, I can't."],
  ),
  SentenceItem(
    sentence: "What's this?",
    chinese: '这是什么？',
    type: '识别',
    variations: ["It's a ___.", "It's ___."],
  ),
  SentenceItem(
    sentence: "Nice to meet you!",
    chinese: '很高兴认识你！',
    type: '问候',
    variations: ["Nice to meet you, too!", "Hello! Nice to meet you!"],
  ),
  SentenceItem(
    sentence: "Thank you!",
    chinese: '谢谢你！',
    type: '礼貌',
    variations: ["You're welcome!", "Thanks!"],
  ),
  SentenceItem(
    sentence: "Good morning!",
    chinese: '早上好！',
    type: '问候',
    variations: ["Good afternoon!", "Good evening!", "Good night!"],
  ),
];

// 获取所有单词按主题分组
Map<String, List<WordItem>> getAllWords() {
  return {
    '文具': stationeryWords,
    '颜色': colorWords,
    '数字': numberWords,
    '家庭': familyWords,
    '动物': animalWords,
    '食物': foodWords,
    '身体': bodyWords,
  };
}
