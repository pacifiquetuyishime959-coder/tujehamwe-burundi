import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data/tujehamwe_data.dart';

void main() {
  runApp(const TujehamweApp());
}

class TujehamweApp extends StatefulWidget {
  const TujehamweApp({super.key});

  @override
  State<TujehamweApp> createState() => _TujehamweAppState();
}

class _TujehamweAppState extends State<TujehamweApp> {
  bool _isKirundi = false;
  bool _entered = false;
  String _userName = 'Jeune Visiteur';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TUJEHAMWE BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00796B),
          primary: const Color(0xFF00796B),
          secondary: const Color(0xFFFF8F00),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F8F7),
      ),
      home: !_entered
          ? TujehamweWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: (name) {
                setState(() {
                  _userName = name.trim().isEmpty ? 'Jeune' : name.trim();
                  _entered = true;
                });
              },
            )
          : TujehamweMainShell(
              isKirundi: _isKirundi,
              userName: _userName,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onLogout: () => setState(() => _entered = false),
            ),
    );
  }
}

class TujehamweWelcomeScreen extends StatefulWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onEnter;

  const TujehamweWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  State<TujehamweWelcomeScreen> createState() => _TujehamweWelcomeScreenState();
}

class _TujehamweWelcomeScreenState extends State<TujehamweWelcomeScreen> {
  final _nameCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF004D40), Color(0xFF00897B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.groups, color: Colors.white, size: 34),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'TUJEHAMWE BURUNDI',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Ubudasa bwacu ntibudutandukanya, twubake hamwe kazoza kacu. »'
                        : '« Nos différences ne nous séparent pas, construisons ensemble notre avenir. »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 14.5, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Urubuga rw’urwaruka ku mahoro, ubumwe, ubumenyi n’akazi.'
                        : 'Paix, cohésion sociale, opportunités et autonomisation des jeunes.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '1. Hitamwo ururimi' : '1. Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => widget.onLanguageChanged(s.first),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '2. Izina canke pseudonyme' : '2. Nom ou pseudonyme public',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _nameCtrl,
              decoration: InputDecoration(
                hintText: rn ? 'Akarorero: Francine' : 'Ex: Francine',
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00796B),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.arrow_forward),
                label: Text(
                  rn ? 'Injira muri TUJEHAMWE' : 'Entrer dans TUJEHAMWE',
                  style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold),
                ),
                onPressed: () => widget.onEnter(_nameCtrl.text),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => widget.onEnter('Visiteur'),
              child: Text(rn ? 'Bandanya nk’umushitsi' : 'Continuer comme visiteur'),
            ),
          ],
        ),
      ),
    );
  }
}

class TujehamweMainShell extends StatefulWidget {
  final bool isKirundi;
  final String userName;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onLogout;

  const TujehamweMainShell({
    super.key,
    required this.isKirundi,
    required this.userName,
    required this.onLanguageChanged,
    required this.onLogout,
  });

  @override
  State<TujehamweMainShell> createState() => _TujehamweMainShellState();
}

class _TujehamweMainShellState extends State<TujehamweMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      DialogueScreen(isKirundi: rn),
      OpportunitiesScreen(isKirundi: rn),
      InitiativesScreen(isKirundi: rn),
      CoursesScreen(isKirundi: rn),
      ProfileAndCvScreen(isKirundi: rn, userName: widget.userName),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00796B),
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('TUJEHAMWE BURUNDI', style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold)),
            Text(
              '${rn ? "Murakaza neza" : "Bienvenue"}, ${widget.userName}',
              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: widget.onLogout,
          ),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF00796B), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.forum_outlined),
            selectedIcon: const Icon(Icons.forum),
            label: rn ? 'Ikiyago' : 'Dialogue',
          ),
          NavigationDestination(
            icon: const Icon(Icons.work_outline),
            selectedIcon: const Icon(Icons.work),
            label: rn ? 'Akazi' : 'Offres',
          ),
          NavigationDestination(
            icon: const Icon(Icons.volunteer_activism_outlined),
            selectedIcon: const Icon(Icons.volunteer_activism),
            label: rn ? 'Ibikorwa' : 'Agir',
          ),
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school),
            label: rn ? 'Inyigisho' : 'Cours',
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: rn ? 'CV' : 'Profil',
          ),
        ],
      ),
    );
  }
}

class DialogueScreen extends StatefulWidget {
  final bool isKirundi;
  const DialogueScreen({super.key, required this.isKirundi});

  @override
  State<DialogueScreen> createState() => _DialogueScreenState();
}

class _DialogueScreenState extends State<DialogueScreen> {
  final List<String> _ideas = [
    'Organiser des tournois sportifs inter-quartiers pour renforcer les liens entre jeunes.',
    'Créer des groupes d’entraide pour préparer des projets agricoles communs.',
  ];
  final _ideaCtrl = TextEditingController();

  @override
  void dispose() {
    _ideaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'Ibiyago vy’amahoro n’ubumwe' : 'Espace de dialogue & débats constructifs',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF004D40)),
        ),
        const SizedBox(height: 10),
        ...initialDialogueTopics.map((t) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      rn ? t.categoryRn : t.categoryFr,
                      style: const TextStyle(fontSize: 11, color: Color(0xFFFF8F00), fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(rn ? t.titleRn : t.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
                    const SizedBox(height: 4),
                    Text(rn ? t.descriptionRn : t.descriptionFr, style: const TextStyle(fontSize: 13, color: Colors.black87)),
                    const SizedBox(height: 6),
                    Text('👥 ${t.participants} ${rn ? "bitavye" : "participants"}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                  ],
                ),
              ),
            )),
        const SizedBox(height: 12),
        Text(
          rn ? 'Shikiriza iciyumviro cubaka' : 'Proposer une idée constructive',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _ideaCtrl,
          maxLines: 2,
          decoration: InputDecoration(
            hintText: rn ? 'Andika iciyumviro mu cubahiro...' : 'Partagez une solution dans le respect...',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00796B), foregroundColor: Colors.white),
          icon: const Icon(Icons.send),
          label: Text(rn ? 'Rungika iciyumviro' : 'Publier ma contribution'),
          onPressed: () {
            if (_ideaCtrl.text.trim().isEmpty) return;
            setState(() {
              _ideas.insert(0, _ideaCtrl.text.trim());
              _ideaCtrl.clear();
            });
          },
        ),
        const SizedBox(height: 12),
        ..._ideas.map((idea) => Card(
              color: const Color(0xFFE0F2F1),
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.lightbulb_outline, color: Color(0xFF00695C)),
                title: Text(idea, style: const TextStyle(fontSize: 13.5)),
              ),
            )),
      ],
    );
  }
}

class OpportunitiesScreen extends StatefulWidget {
  final bool isKirundi;
  const OpportunitiesScreen({super.key, required this.isKirundi});

  @override
  State<OpportunitiesScreen> createState() => _OpportunitiesScreenState();
}

class _OpportunitiesScreenState extends State<OpportunitiesScreen> {
  final Set<String> _saved = {};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(10)),
          child: Text(
            rn
                ? '⚠️ Ntukigere uriha amahera umuntu atazwi ngo uronke akazi canke bourse.'
                : '⚠️ Ne payez jamais de frais à des personnes non vérifiées pour obtenir un emploi, un stage ou une bourse.',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 12),
        ...youthOpportunitiesList.map((o) {
          final isSaved = _saved.contains(o.id);
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: const Color(0xFF00796B), borderRadius: BorderRadius.circular(6)),
                        child: Text(rn ? o.typeRn : o.typeFr, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                      const Spacer(),
                      Text('📅 ${o.deadline}', style: const TextStyle(fontSize: 11.5, color: Colors.black54)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(rn ? o.titleRn : o.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  Text('${o.org} · 📍 ${o.location}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                  const SizedBox(height: 6),
                  Text(rn ? o.descriptionRn : o.descriptionFr, style: const TextStyle(fontSize: 13)),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
                      label: Text(isSaved ? (rn ? 'Vyabitswe' : 'Enregistré') : (rn ? 'Bika' : 'Enregistrer')),
                      onPressed: () {
                        setState(() {
                          if (isSaved) {
                            _saved.remove(o.id);
                          } else {
                            _saved.add(o.id);
                          }
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class InitiativesScreen extends StatefulWidget {
  final bool isKirundi;
  const InitiativesScreen({super.key, required this.isKirundi});

  @override
  State<InitiativesScreen> createState() => _InitiativesScreenState();
}

class _InitiativesScreenState extends State<InitiativesScreen> {
  final Set<String> _joined = {};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: communityInitiativesList.length,
      itemBuilder: (context, i) {
        final item = communityInitiativesList[i];
        final isJoined = _joined.contains(item.id);
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? item.titleRn : item.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 4),
                Text('📍 ${item.location} · 📅 ${item.date}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                Text(item.org, style: const TextStyle(fontSize: 12, color: Color(0xFF00796B), fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Text(rn ? item.descriptionRn : item.descriptionFr, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text('${item.spotsLeft} ${rn ? "ibibanza" : "places"}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                    const Spacer(),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isJoined ? Colors.grey : const Color(0xFF00796B),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          if (isJoined) {
                            _joined.remove(item.id);
                          } else {
                            _joined.add(item.id);
                          }
                        });
                      },
                      child: Text(isJoined ? (rn ? 'Wiyandikishije ✓' : 'Inscrit ✓') : (rn ? 'Kwitabira' : 'Rejoindre')),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CoursesScreen extends StatefulWidget {
  final bool isKirundi;
  const CoursesScreen({super.key, required this.isKirundi});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final Set<int> _done = {1};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final progress = _done.length / skillCoursesList.length;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE0F2F1),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? 'Iterambere ryanje mu nyigisho' : 'Ma progression', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF004D40))),
                const SizedBox(height: 6),
                Text('${(progress * 100).round()} % — ${_done.length} / ${skillCoursesList.length}'),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: progress, minHeight: 9, borderRadius: BorderRadius.circular(6)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...skillCoursesList.map((c) {
          final isDone = _done.contains(c.number);
          final lessons = rn ? c.lessonsRn : c.lessonsFr;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: isDone ? const Color(0xFF00796B) : Colors.grey.shade300,
                child: isDone
                    ? const Icon(Icons.check, color: Colors.white, size: 18)
                    : Text('${c.number}', style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
              ),
              title: Text(rn ? c.titleRn : c.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              subtitle: Text('⏱ ${c.duration}', style: const TextStyle(fontSize: 12)),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...lessons.map((l) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $l', style: const TextStyle(fontSize: 13.5)),
                          )),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDone ? Colors.grey : const Color(0xFF00796B),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            if (isDone) {
                              _done.remove(c.number);
                            } else {
                              _done.add(c.number);
                            }
                          });
                        },
                        child: Text(isDone ? (rn ? 'Vyarangiye ✓' : 'Terminé ✓') : (rn ? 'Heza iki cigwa' : 'Marquer comme lu')),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class ProfileAndCvScreen extends StatefulWidget {
  final bool isKirundi;
  final String userName;

  const ProfileAndCvScreen({
    super.key,
    required this.isKirundi,
    required this.userName,
  });

  @override
  State<ProfileAndCvScreen> createState() => _ProfileAndCvScreenState();
}

class _ProfileAndCvScreenState extends State<ProfileAndCvScreen> {
  final _studiesCtrl = TextEditingController(text: 'Humanités / Université');
  final _skillsCtrl = TextEditingController(text: 'Communication, Bureautique, Travail d’équipe');
  final _langCtrl = TextEditingController(text: 'Kirundi, Français');

  @override
  void dispose() {
    _studiesCtrl.dispose();
    _skillsCtrl.dispose();
    _langCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'CV yanje (Mon CV numérique)' : 'Mon CV numérique',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF004D40)),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _studiesCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Amashure' : 'Niveau d’études / Diplômes',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _skillsCtrl,
          maxLines: 2,
          decoration: InputDecoration(
            labelText: rn ? 'Ubumenyi' : 'Compétences',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _langCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Indimi' : 'Langues parlées',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00796B), foregroundColor: Colors.white),
          icon: const Icon(Icons.copy),
          label: Text(rn ? 'Koporora CV yanje' : 'Copier le résumé de mon CV'),
          onPressed: () {
            final cv = 'Nom : ${widget.userName}\nÉtudes : ${_studiesCtrl.text}\nCompétences : ${_skillsCtrl.text}\nLangues : ${_langCtrl.text}';
            Clipboard.setData(ClipboardData(text: cv));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(rn ? 'CV yakoporowe!' : 'Résumé du CV copié !')),
            );
          },
        ),
        const SizedBox(height: 20),
        Card(
          color: const Color(0xFFFFF3E0),
          child: ListTile(
            leading: const Icon(Icons.shield_outlined, color: Color(0xFFE65100)),
            title: Text(rn ? 'Menyesha ibintu bidatekaniwe' : 'Signaler une situation préoccupante', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            subtitle: Text(
              rn
                  ? 'Iyi porogaramu ntusimbura igipolisi. Mu kaga kihuta, hamagara 117.'
                  : 'En cas de danger immédiat, contactez directement les services compétents (117) ou une personne de confiance.',
              style: const TextStyle(fontSize: 12.5),
            ),
          ),
        ),
      ],
    );
  }
}
