import 'package:flutter/material.dart';

void main() => runApp(const UltimoSinalApp());

const bg = Color(0xFF0B1014);
const panel = Color(0xFF151D23);
const green = Color(0xFF2E8068);
const muted = Color(0xFF91A0A8);

class UltimoSinalApp extends StatelessWidget {
  const UltimoSinalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Último Sinal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: green, secondary: Color(0xFFB9D6C9),
          surface: panel,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const SetupScreen(),
    );
  }
}

class PlayerProfile {
  String nickname;
  String age;
  String occupation;
  String bio;
  PlayerProfile({this.nickname = '', this.age = '', this.occupation = 'Outra',
    this.bio = ''});
}

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});
  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final nick = TextEditingController();
  final age = TextEditingController();
  final bio = TextEditingController();
  String occupation = 'Outra';
  @override
  void dispose() { nick.dispose(); age.dispose(); bio.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                const Icon(Icons.cell_tower, size: 48, color: green),
                const SizedBox(height: 16),
                const Text('ÚLTIMO SINAL', textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 29, letterSpacing: 4, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                const Text('Antes que o mundo fique em silêncio, defina quem você será.',
                  textAlign: TextAlign.center, style: TextStyle(color: muted)),
                const SizedBox(height: 32),
                const Text('CRIAR IDENTIDADE', style: TextStyle(letterSpacing: 2, color: green, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                _field('Nickname', nick, 'Como os outros sobreviventes vão chamar você'),
                const SizedBox(height: 12),
                _field('Idade do personagem', age, 'Idade', numeric: true),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: occupation,
                  decoration: const InputDecoration(labelText: 'Vida antes do surto', filled: true, fillColor: panel, border: OutlineInputBorder()),
                  items: ['Entregador','Estudante','Enfermeiro','Policial','Mecânico','Outra']
                    .map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
                  onChanged: (v) => setState(() => occupation = v ?? 'Outra'),
                ),
                const SizedBox(height: 12),
                _field('Descrição', bio, 'Conte um pouco sobre seu personagem', maxLines: 3),
                const SizedBox(height: 22),
                FilledButton(
                  onPressed: () {
                    if (nick.text.trim().isEmpty || age.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Preencha nickname e idade para continuar.')));
                      return;
                    }
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                      builder: (_) => PhoneHome(profile: PlayerProfile(
                        nickname: nick.text.trim(), age: age.text.trim(),
                        occupation: occupation, bio: bio.text.trim()))));
                  },
                  child: const Padding(padding: EdgeInsets.all(14), child: Text('ENTRAR NO MUNDO')),
                ),
                const SizedBox(height: 12),
                const Text('Protótipo local • Personagens e eventos ainda são demonstrativos.',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: muted)),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController controller, String hint,
      {bool numeric = false, int maxLines = 1}) {
    return TextField(
      controller: controller,
      keyboardType: numeric ? TextInputType.number : TextInputType.text,
      maxLines: maxLines,
      decoration: InputDecoration(labelText: label, hintText: hint, filled: true,
        fillColor: panel, border: const OutlineInputBorder()),
    );
  }
}

class PhoneHome extends StatefulWidget {
  final PlayerProfile profile;
  const PhoneHome({super.key, required this.profile});
  @override
  State<PhoneHome> createState() => _PhoneHomeState();
}

class _PhoneHomeState extends State<PhoneHome> {
  int tab = 0;
  final List<String> chatLog = [
    'Lucas: Você está recebendo minhas mensagens?',
    'Lucas: A televisão acabou de interromper a programação.',
    'Lucas: Estão falando de uma confusão no pronto-socorro. Ninguém explica direito.',
  ];
  String status = 'Conectado • rede instável';

  @override
  Widget build(BuildContext context) {
    final pages = [
      _messages(),
      _simplePage(Icons.map_outlined, 'MAPA', 'Mapa da região será conectado ao sistema de locais e eventos.'),
      _simplePage(Icons.newspaper_outlined, 'NOTÍCIAS', 'Boletins, alertas e notícias do mundo de Último Sinal.'),
      _simplePage(Icons.photo_library_outlined, 'GALERIA', 'Fotos, vídeos e arquivos recebidos aparecerão aqui.'),
      _profile(),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text('ÚLTIMO SINAL', style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
        actions: [Padding(padding: const EdgeInsets.only(right: 16), child: Icon(Icons.signal_cellular_alt, color: Colors.orange.shade300))],
      ),
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.map_outlined), label: 'Mapa'),
          NavigationDestination(icon: Icon(Icons.newspaper_outlined), label: 'Notícias'),
          NavigationDestination(icon: Icon(Icons.photo_library_outlined), label: 'Galeria'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Perfil'),
        ],
      ),
    );
  }

  Widget _messages() => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Text(status, style: const TextStyle(color: muted, fontSize: 12)),
      const SizedBox(height: 12),
      _chatTile('Lucas', 'Você está recebendo minhas mensagens?', '22:47', Icons.person, () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(
          title: 'Lucas', initial: chatLog, onNewMessage: (m) => setState(() => chatLog.add(m)))));
      }),
      _chatTile('Grupo • Ponto de Encontro', 'Marina: alguém tem notícias?', '22:31', Icons.groups, () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(
          title: 'Ponto de Encontro',
          initial: ['Marina: Alguém tem notícias do hospital?', 'Roberto: A rede está caindo por aqui.'],
          onNewMessage: (_) {})));
      }),
      const SizedBox(height: 22),
      const Text('NARRAÇÃO', style: TextStyle(color: green, letterSpacing: 2, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Card(color: panel, child: Padding(padding: EdgeInsets.all(16),
        child: Text('22h51. A chuva engrossa. O sinal do celular oscila, mas as mensagens ainda chegam. Por enquanto, a cidade parece normal à distância.'))),
    ],
  );

  Widget _chatTile(String name, String preview, String time, IconData icon, VoidCallback onTap) =>
    Card(color: panel, child: ListTile(
      onTap: onTap,
      leading: CircleAvatar(backgroundColor: green.withOpacity(.25), child: Icon(icon, color: Colors.white)),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(preview, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Text(time, style: const TextStyle(color: muted, fontSize: 11)),
    ));

  Widget _simplePage(IconData icon, String title, String message) => Center(
    child: Padding(padding: const EdgeInsets.all(28), child: Column(
      mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, size: 58, color: green), const SizedBox(height: 18),
        Text(title, style: const TextStyle(fontSize: 22, letterSpacing: 3, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10), Text(message, textAlign: TextAlign.center, style: const TextStyle(color: muted)),
        const SizedBox(height: 18), const Chip(label: Text('MÓDULO EM DESENVOLVIMENTO')),
      ],
    )),
  );

  Widget _profile() => ListView(padding: const EdgeInsets.all(20), children: [
    const CircleAvatar(radius: 42, backgroundColor: green, child: Icon(Icons.person, size: 48)),
    const SizedBox(height: 14),
    Text(widget.profile.nickname, textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
    Text('${widget.profile.age} anos • ${widget.profile.occupation}', textAlign: TextAlign.center, style: const TextStyle(color: muted)),
    const SizedBox(height: 24),
    const Text('SOBRE MIM', style: TextStyle(color: green, letterSpacing: 2)),
    const SizedBox(height: 8),
    Text(widget.profile.bio.isEmpty ? 'Nenhuma descrição adicionada.' : widget.profile.bio),
    const Divider(height: 32),
    const ListTile(leading: Icon(Icons.access_time), title: Text('Relógio do mundo'), subtitle: Text('Simulação local demonstrativa')),
    const ListTile(leading: Icon(Icons.save_outlined), title: Text('Progresso'), subtitle: Text('Salvamento persistente será adicionado na próxima etapa')),
  ]);
}

class ChatScreen extends StatefulWidget {
  final String title;
  final List<String> initial;
  final ValueChanged<String> onNewMessage;
  const ChatScreen({super.key, required this.title, required this.initial, required this.onNewMessage});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late List<String> messages;
  final controller = TextEditingController();
  @override
  void initState() { super.initState(); messages = List.of(widget.initial); }
  @override
  void dispose() { controller.dispose(); super.dispose(); }

  void send(String text) {
    if (text.trim().isEmpty) return;
    setState(() => messages.add('Você: ${text.trim()}'));
    widget.onNewMessage('Você: ${text.trim()}');
    controller.clear();
    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      setState(() => messages.add(widget.title == 'Lucas'
        ? 'Lucas: Entendi. Vou ficar atento e te aviso se acontecer alguma coisa.'
        : 'Sistema: Sua mensagem foi enviada.'));
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(widget.title), const Text('online há pouco • sinal instável', style: TextStyle(fontSize: 11, color: muted)),
    ])),
    body: Column(children: [
      Expanded(child: ListView.builder(padding: const EdgeInsets.all(14), itemCount: messages.length,
        itemBuilder: (_, i) {
          final mine = messages[i].startsWith('Você:');
          return Align(alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 310),
              margin: const EdgeInsets.symmetric(vertical: 5),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: mine ? const Color(0xFF1D5949) : panel,
                borderRadius: BorderRadius.circular(14)),
              child: Text(messages[i].replaceFirst(RegExp(r'^[^:]+: '), '')),
            ));
        })),
      Padding(padding: const EdgeInsets.fromLTRB(10, 6, 10, 12), child: Row(children: [
        Expanded(child: TextField(controller: controller, onSubmitted: send,
          decoration: const InputDecoration(hintText: 'Mensagem', filled: true, fillColor: panel,
            border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(24)))))),
        const SizedBox(width: 8),
        IconButton.filled(onPressed: () => send(controller.text), icon: const Icon(Icons.send)),
      ])),
    ]),
  );
}
