import 'package:flutter/material.dart';
import 'package:kccs_learning_app/commons/colors.dart';


class KanaTabViewPage extends StatelessWidget {
  const KanaTabViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          title: const Text("Kana Alphabet"),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: "Hiragana"),
              Tab(text: "Katakana"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            KanaAlphabetPage(isHiragana: true),
            KanaAlphabetPage(isHiragana: false),
          ],
        ),
      ),
    );
  }
}

class KanaAlphabetPage extends StatelessWidget {
  final bool isHiragana;

  const KanaAlphabetPage({super.key, required this.isHiragana});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: kanaGrid.length,
      itemBuilder: (context, rowIndex) {
        final row = kanaGrid[rowIndex];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: row.map((kana) {
              final character = isHiragana ? kana.hiragana : kana.katakana;
              return KanaTile(character: character, romaji: kana.romaji);
            }).toList(),
          ),
        );
      },
    );
  }
}

class KanaTile extends StatelessWidget {
  final String character;
  final String romaji;

  const KanaTile({super.key, required this.character, required this.romaji});

  @override
  Widget build(BuildContext context) {
    if (character.isEmpty) return const SizedBox(width: 60);

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [AppColors.cardGradientStartDark, AppColors.cardGradientEndDark]
              : [AppColors.cardGradientStartLight, AppColors.cardGradientEndLight],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: isDark ? AppColors.shadowDark : AppColors.shadowLight,
            blurRadius: 4,
            offset: const Offset(1, 2),
          ),
        ],
      ),
      width: 60,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            character,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).textTheme.bodyLarge?.color,
            ),
          ),
          Text(
            romaji,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
          ),
        ],
      ),
    );
  }
}


final List<List<Kana>> kanaGrid = [
  // Vowels
  [
    Kana(romaji: 'a', hiragana: 'あ', katakana: 'ア'),
    Kana(romaji: 'i', hiragana: 'い', katakana: 'イ'),
    Kana(romaji: 'u', hiragana: 'う', katakana: 'ウ'),
    Kana(romaji: 'e', hiragana: 'え', katakana: 'エ'),
    Kana(romaji: 'o', hiragana: 'お', katakana: 'オ'),
  ],
  // K-group
  [
    Kana(romaji: 'ka', hiragana: 'か', katakana: 'カ'),
    Kana(romaji: 'ki', hiragana: 'き', katakana: 'キ'),
    Kana(romaji: 'ku', hiragana: 'く', katakana: 'ク'),
    Kana(romaji: 'ke', hiragana: 'け', katakana: 'ケ'),
    Kana(romaji: 'ko', hiragana: 'こ', katakana: 'コ'),
  ],
  // G-group
  [
    Kana(romaji: 'ga', hiragana: 'が', katakana: 'ガ'),
    Kana(romaji: 'gi', hiragana: 'ぎ', katakana: 'ギ'),
    Kana(romaji: 'gu', hiragana: 'ぐ', katakana: 'グ'),
    Kana(romaji: 'ge', hiragana: 'げ', katakana: 'ゲ'),
    Kana(romaji: 'go', hiragana: 'ご', katakana: 'ゴ'),
  ],
  // S-group
  [
    Kana(romaji: 'sa', hiragana: 'さ', katakana: 'サ'),
    Kana(romaji: 'shi', hiragana: 'し', katakana: 'シ'),
    Kana(romaji: 'su', hiragana: 'す', katakana: 'ス'),
    Kana(romaji: 'se', hiragana: 'せ', katakana: 'セ'),
    Kana(romaji: 'so', hiragana: 'そ', katakana: 'ソ'),
  ],
  // Z-group
  [
    Kana(romaji: 'za', hiragana: 'ざ', katakana: 'ザ'),
    Kana(romaji: 'ji', hiragana: 'じ', katakana: 'ジ'),
    Kana(romaji: 'zu', hiragana: 'ず', katakana: 'ズ'),
    Kana(romaji: 'ze', hiragana: 'ぜ', katakana: 'ゼ'),
    Kana(romaji: 'zo', hiragana: 'ぞ', katakana: 'ゾ'),
  ],
  // T-group
  [
    Kana(romaji: 'ta', hiragana: 'た', katakana: 'タ'),
    Kana(romaji: 'chi', hiragana: 'ち', katakana: 'チ'),
    Kana(romaji: 'tsu', hiragana: 'つ', katakana: 'ツ'),
    Kana(romaji: 'te', hiragana: 'て', katakana: 'テ'),
    Kana(romaji: 'to', hiragana: 'と', katakana: 'ト'),
  ],
  // D-group
  [
    Kana(romaji: 'da', hiragana: 'だ', katakana: 'ダ'),
    Kana(romaji: 'ji', hiragana: 'ぢ', katakana: 'ヂ'),
    Kana(romaji: 'zu', hiragana: 'づ', katakana: 'ヅ'),
    Kana(romaji: 'de', hiragana: 'で', katakana: 'デ'),
    Kana(romaji: 'do', hiragana: 'ど', katakana: 'ド'),
  ],
  // N-group
  [
    Kana(romaji: 'na', hiragana: 'な', katakana: 'ナ'),
    Kana(romaji: 'ni', hiragana: 'に', katakana: 'ニ'),
    Kana(romaji: 'nu', hiragana: 'ぬ', katakana: 'ヌ'),
    Kana(romaji: 'ne', hiragana: 'ね', katakana: 'ネ'),
    Kana(romaji: 'no', hiragana: 'の', katakana: 'ノ'),
  ],
  // H-group
  [
    Kana(romaji: 'ha', hiragana: 'は', katakana: 'ハ'),
    Kana(romaji: 'hi', hiragana: 'ひ', katakana: 'ヒ'),
    Kana(romaji: 'fu', hiragana: 'ふ', katakana: 'フ'),
    Kana(romaji: 'he', hiragana: 'へ', katakana: 'ヘ'),
    Kana(romaji: 'ho', hiragana: 'ほ', katakana: 'ホ'),
  ],
  // B-group
  [
    Kana(romaji: 'ba', hiragana: 'ば', katakana: 'バ'),
    Kana(romaji: 'bi', hiragana: 'び', katakana: 'ビ'),
    Kana(romaji: 'bu', hiragana: 'ぶ', katakana: 'ブ'),
    Kana(romaji: 'be', hiragana: 'べ', katakana: 'ベ'),
    Kana(romaji: 'bo', hiragana: 'ぼ', katakana: 'ボ'),
  ],
  // P-group
  [
    Kana(romaji: 'pa', hiragana: 'ぱ', katakana: 'パ'),
    Kana(romaji: 'pi', hiragana: 'ぴ', katakana: 'ピ'),
    Kana(romaji: 'pu', hiragana: 'ぷ', katakana: 'プ'),
    Kana(romaji: 'pe', hiragana: 'ぺ', katakana: 'ペ'),
    Kana(romaji: 'po', hiragana: 'ぽ', katakana: 'ポ'),
  ],
  // M-group
  [
    Kana(romaji: 'ma', hiragana: 'ま', katakana: 'マ'),
    Kana(romaji: 'mi', hiragana: 'み', katakana: 'ミ'),
    Kana(romaji: 'mu', hiragana: 'む', katakana: 'ム'),
    Kana(romaji: 'me', hiragana: 'め', katakana: 'メ'),
    Kana(romaji: 'mo', hiragana: 'も', katakana: 'モ'),
  ],
  // Y-group
  [
    Kana(romaji: 'ya', hiragana: 'や', katakana: 'ヤ'),
    Kana(romaji: '', hiragana: '', katakana: ''), // no yi
    Kana(romaji: 'yu', hiragana: 'ゆ', katakana: 'ユ'),
    Kana(romaji: '', hiragana: '', katakana: ''), // no ye
    Kana(romaji: 'yo', hiragana: 'よ', katakana: 'ヨ'),
  ],
  // R-group
  [
    Kana(romaji: 'ra', hiragana: 'ら', katakana: 'ラ'),
    Kana(romaji: 'ri', hiragana: 'り', katakana: 'リ'),
    Kana(romaji: 'ru', hiragana: 'る', katakana: 'ル'),
    Kana(romaji: 're', hiragana: 'れ', katakana: 'レ'),
    Kana(romaji: 'ro', hiragana: 'ろ', katakana: 'ロ'),
  ],
  // W-group
  [
    Kana(romaji: 'wa', hiragana: 'わ', katakana: 'ワ'),
    Kana(romaji: '', hiragana: '', katakana: ''), // no wi
    Kana(romaji: '', hiragana: '', katakana: ''), // no wu
    Kana(romaji: '', hiragana: '', katakana: ''), // no we
    Kana(romaji: 'wo', hiragana: 'を', katakana: 'ヲ'),
  ],
  // N
  [
    Kana(romaji: 'n', hiragana: 'ん', katakana: 'ン'),
  ],
];
class Kana {
  final String romaji;
  final String hiragana;
  final String katakana;

  Kana({required this.romaji, required this.hiragana, required this.katakana});
}
