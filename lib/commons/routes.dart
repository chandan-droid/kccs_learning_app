import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kccs_learning_app/screens/tab_pages/profile_tab.dart';

import '../screens/alphabet_page.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/vocabulary': (context) => const VocabularyPage(),
  '/kanji': (context) => const KanjiPage(),
  '/alphabets': (context) => const KanaTabViewPage(),
  '/conversation': (context) => const ConversationPage(),
  '/grammar': (context) => const GrammarPage(),
  '/test-vocabulary': (context) => const VocabularyTestPage(),
  '/profile' : (context) => const ProfileTabPage()
};


class VocabularyPage extends StatelessWidget {
  const VocabularyPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text('Vocabulary')));
}

class KanjiPage extends StatelessWidget {
  const KanjiPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text('Kanji')));
}



class ConversationPage extends StatelessWidget {
  const ConversationPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text('Conversation')));
}

class GrammarPage extends StatelessWidget {
  const GrammarPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text('Grammar')));
}

class VocabularyTestPage extends StatelessWidget {
  const VocabularyTestPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text('Test Vocabulary')));
}
