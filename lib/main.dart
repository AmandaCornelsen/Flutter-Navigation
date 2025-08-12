import 'package:flutter/material.dart';

void main() {
  runApp(const DevFestLineUp());
}

// Função global para ícone da categoria
IconData getCategoryIcon(TalkCategory category) {
  switch (category) {
    case TalkCategory.android:
      return Icons.android;
    case TalkCategory.ios:
      return Icons.phone_iphone;
    case TalkCategory.flutter:
      return Icons.flutter_dash;
  }
}

class DevFestLineUp extends StatelessWidget {
  const DevFestLineUp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DevFest LineUp ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Talk> _talksFavorite = [];

  final List<Talk> talks = [
    Talk(
      "Jetpack Compose e o Futuro das UIs Android",
      "Amanda Cornelsen",
      "10:00 AM",
      "Como o Jetpack Compose está mudando a forma como desenvolvemos interfaces para Android",
      TalkCategory.android,
    ),
    Talk(
      "SwiftUI: Interfaces com Menos Codigo",
      "Eric Brito",
      "11:00 AM",
      "Como o SwiftUI tem revolucionado o desenvolvimento de interfaces no ecossistema Apple",
      TalkCategory.ios,
    ),
    Talk(
      "Integração Flutter com Plataformas Nativas",
      "Amanda Cornelsen",
      "12:00 PM",
      "Uma introdução prática à arquitetura limpa com Flutter e Dart",
      TalkCategory.flutter,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("DevFest LineUp")),
      body: ListView.builder(
        itemCount: talks.length,
        itemBuilder: (context, index) {
          final talk = talks[index];
          final isFavorite = _talksFavorite.contains(talk);
          return ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TalkPage(talk: talk)),
              );
            },
            title: Text(talk.title),
            subtitle: Text('${talk.speaker} • ${talk.time}'),
            leading: CircleAvatar(
              backgroundColor: Colors.indigo.shade100,
              child: Icon(
                getCategoryIcon(talk.category),
                color: Colors.indigo,
              ),
            ),
            trailing: IconButton(
              onPressed: () {
                setState(() {
                  if (isFavorite) {
                    _talksFavorite.remove(talk);
                  } else {
                    _talksFavorite.add(talk);
                  }
                });
              },
              icon: isFavorite
                  ? const Icon(Icons.favorite, color: Colors.red)
                  : const Icon(Icons.favorite),
            ),
          );
        },
      ),
    );
  }
}

enum TalkCategory { android, ios, flutter }

class Talk {
  final String title;
  final String speaker;
  final String time;
  final String description;
  final TalkCategory category;

  Talk(this.title, this.speaker, this.time, this.description, this.category);
}

class TalkPage extends StatelessWidget {
  final Talk talk;

  const TalkPage({super.key, required this.talk});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detalhe da talk")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.indigo.shade100,
                  child: Icon(
                    getCategoryIcon(talk.category),
                    color: Colors.indigo,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    talk.title,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                   TextButton.icon(
            icon: Icon(Icons.arrow_back),
            label: Text("Voltar"),
            onPressed: () {
              Navigator.pop(context);
            } 
        )
              ],
            ),
            SizedBox(height: 16),
            Text(
              "Palestrante: ${talk.speaker}",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 8),
            Text(
              "Horário: ${talk.time}",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              talk.description,
              style: TextStyle(fontSize: 16),
            ),
          ],
      ),
    )
    );
  }
} 