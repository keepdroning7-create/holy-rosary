import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const RosaryApp());
}

// =========================================================================
// Theme
// =========================================================================

const Color kCream = Color(0xFFF7F2E7);
const Color kInk = Color(0xFF2C2118);
const Color kInkSoft = Color(0xFF6B5B4A);
const Color kAccent = Color(0xFF8B1A1A);
const Color kAccentSoft = Color(0xFFB13838);
const Color kGold = Color(0xFFB8860B);
const Color kBead = Color(0xFF6B4B2A);

class RosaryApp extends StatelessWidget {
  const RosaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Holy Rosary',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: kCream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kAccent,
          primary: kAccent,
          secondary: kGold,
          surface: Colors.white,
          onSurface: kInk,
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontFamily: 'serif',
            color: kAccent,
            fontSize: 34,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
          headlineMedium: TextStyle(
            fontFamily: 'serif',
            color: kAccent,
            fontSize: 24,
            fontWeight: FontWeight.w500,
          ),
          titleLarge: TextStyle(
            fontFamily: 'serif',
            color: kAccent,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
          bodyLarge: TextStyle(
            fontFamily: 'serif',
            color: kInk,
            fontSize: 18,
            height: 1.5,
          ),
          bodyMedium: TextStyle(color: kInkSoft, fontSize: 14, height: 1.4),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

// =========================================================================
// Data
// =========================================================================

enum MysterySetKind { joyful, sorrowful, glorious, luminous }

class Mystery {
  const Mystery({
    required this.title,
    required this.desc,
    required this.quote,
    required this.ref,
  });
  final String title;
  final String desc;
  final String quote;
  final String ref;
}

class MysterySet {
  const MysterySet({
    required this.kind,
    required this.label,
    required this.shortLabel,
    required this.days,
    required this.items,
  });
  final MysterySetKind kind;
  final String label;
  final String shortLabel;
  final String days;
  final List<Mystery> items;
}

class Prayers {
  static const String signOfCross =
      'In the name of the Father, and of the Son, and of the Holy Spirit. Amen.';

  static const String apostlesCreed =
      "I believe in God, the Father Almighty, Creator of Heaven and earth; "
      "and in Jesus Christ, His only Son, our Lord; Who was conceived by the Holy Spirit, "
      "born of the Virgin Mary, suffered under Pontius Pilate, was crucified, died, and was buried. "
      "He descended into hell; on the third day He rose again from the dead; "
      "He ascended into Heaven, and is seated at the right hand of God the Father Almighty; "
      "from thence He shall come to judge the living and the dead. "
      "I believe in the Holy Spirit, the Holy Catholic Church, the communion of saints, "
      "the forgiveness of sins, the resurrection of the body, and life everlasting. Amen.";

  static const String ourFather =
      "Our Father, Who art in Heaven, hallowed be Thy name; Thy Kingdom come; "
      "Thy will be done on earth as it is in Heaven. Give us this day our daily bread, "
      "and forgive us our trespasses, as we forgive those who trespass against us; "
      "and lead us not into temptation, but deliver us from evil. Amen.";

  static const String hailMary =
      "Hail Mary, full of grace, the Lord is with thee. Blessed art thou amongst women, "
      "and blessed is the fruit of thy womb, Jesus. Holy Mary, Mother of God, "
      "pray for us sinners, now and at the hour of our death. Amen.";

  static const String gloryBe =
      "Glory be to the Father, and to the Son, and to the Holy Spirit; "
      "as it was in the beginning, is now, and ever shall be, world without end. Amen.";

  static const String fatima =
      "O my Jesus, forgive us our sins, save us from the fires of hell, "
      "lead all souls to Heaven, especially those in most need of Thy mercy. Amen.";

  static const String hailHolyQueen =
      "Hail, Holy Queen, Mother of Mercy, our life, our sweetness, and our hope. "
      "To thee do we cry, poor banished children of Eve. To thee do we send up our sighs, "
      "mourning and weeping in this valley of tears. Turn then, most gracious Advocate, "
      "thine eyes of mercy toward us, and after this our exile, show unto us the blessed "
      "fruit of thy womb, Jesus. O clement, O loving, O sweet Virgin Mary. "
      "Pray for us, O Holy Mother of God, that we may be made worthy of the promises of Christ. Amen.";
}

const Map<MysterySetKind, MysterySet> kMysteries = {
  MysterySetKind.joyful: MysterySet(
    kind: MysterySetKind.joyful,
    label: 'The Joyful Mysteries',
    shortLabel: 'Joyful',
    days: 'Mon \u00B7 Sat',
    items: [
      Mystery(
        title: 'The Annunciation',
        desc: 'The angel Gabriel announces to Mary that she will conceive the Son of God.',
        quote: 'Behold the handmaid of the Lord: be it done to me according to thy word.',
        ref: 'Luke 1:38',
      ),
      Mystery(
        title: 'The Visitation',
        desc: 'Mary visits her cousin Elizabeth, who greets her as the Mother of the Lord.',
        quote: 'Blessed art thou among women, and blessed is the fruit of thy womb.',
        ref: 'Luke 1:42',
      ),
      Mystery(
        title: 'The Nativity',
        desc: 'Jesus is born in Bethlehem and laid in a manger.',
        quote: 'This day is born to you a Saviour, who is Christ the Lord, in the city of David.',
        ref: 'Luke 2:11',
      ),
      Mystery(
        title: 'The Presentation in the Temple',
        desc: 'Mary and Joseph present the infant Jesus in the Temple, where Simeon prophesies.',
        quote:
            'My eyes have seen thy salvation, which thou hast prepared before the face of all peoples: a light to the revelation of the Gentiles, and the glory of thy people Israel.',
        ref: 'Luke 2:30-32',
      ),
      Mystery(
        title: 'The Finding of Jesus in the Temple',
        desc: 'After three days of searching, Mary and Joseph find the child Jesus teaching the elders.',
        quote: "Did you not know that I must be about my Father's business?",
        ref: 'Luke 2:49',
      ),
    ],
  ),
  MysterySetKind.sorrowful: MysterySet(
    kind: MysterySetKind.sorrowful,
    label: 'The Sorrowful Mysteries',
    shortLabel: 'Sorrowful',
    days: 'Tue \u00B7 Fri',
    items: [
      Mystery(
        title: 'The Agony in the Garden',
        desc: "Jesus prays in Gethsemane under the weight of the world's sins.",
        quote:
            'My Father, if it be possible, let this chalice pass from me. Nevertheless, not as I will but as thou wilt.',
        ref: 'Matthew 26:39',
      ),
      Mystery(
        title: 'The Scourging at the Pillar',
        desc: 'Jesus is cruelly scourged by order of Pilate.',
        quote: 'Then therefore Pilate took Jesus and scourged him.',
        ref: 'John 19:1',
      ),
      Mystery(
        title: 'The Crowning with Thorns',
        desc: 'Soldiers mock Jesus and crown Him with thorns; Pilate presents Him to the crowd.',
        quote:
            'Jesus therefore came forth, bearing the crown of thorns and the purple garment. And he saith to them: Behold the Man.',
        ref: 'John 19:5',
      ),
      Mystery(
        title: 'The Carrying of the Cross',
        desc: 'Jesus carries His cross to Calvary.',
        quote:
            'And bearing his own cross, he went forth to the place which is called Calvary, but in Hebrew Golgotha.',
        ref: 'John 19:17',
      ),
      Mystery(
        title: 'The Crucifixion and Death of Our Lord',
        desc: 'Jesus is nailed to the cross and dies for our salvation.',
        quote:
            'Jesus crying with a loud voice, said: Father, into thy hands I commend my spirit. And saying this, he gave up the ghost.',
        ref: 'Luke 23:46',
      ),
    ],
  ),
  MysterySetKind.glorious: MysterySet(
    kind: MysterySetKind.glorious,
    label: 'The Glorious Mysteries',
    shortLabel: 'Glorious',
    days: 'Wed \u00B7 Sun',
    items: [
      Mystery(
        title: 'The Resurrection',
        desc: 'Jesus rises from the dead on the third day.',
        quote: 'He is not here. For he is risen, as he said. Come, and see the place where the Lord was laid.',
        ref: 'Matthew 28:6',
      ),
      Mystery(
        title: 'The Ascension',
        desc: 'Jesus ascends into Heaven forty days after His Resurrection.',
        quote:
            'And when he had said these things, while they looked on, he was raised up: and a cloud received him out of their sight.',
        ref: 'Acts 1:9',
      ),
      Mystery(
        title: 'The Descent of the Holy Spirit',
        desc: 'The Holy Spirit descends upon the Apostles and Mary at Pentecost.',
        quote:
            'There appeared to them parted tongues, as it were of fire, and it sat upon every one of them: and they were all filled with the Holy Ghost.',
        ref: 'Acts 2:3-4',
      ),
      Mystery(
        title: 'The Assumption of Mary',
        desc: 'The Blessed Virgin Mary is assumed body and soul into Heaven.',
        quote:
            'He that is mighty hath done great things to me, and holy is his name. From henceforth all generations shall call me blessed.',
        ref: 'Luke 1:48-49',
      ),
      Mystery(
        title: 'The Coronation of Mary',
        desc: 'Mary is crowned Queen of Heaven and earth.',
        quote:
            'A great sign appeared in heaven: a woman clothed with the sun, and the moon under her feet, and on her head a crown of twelve stars.',
        ref: 'Apocalypse 12:1',
      ),
    ],
  ),
  MysterySetKind.luminous: MysterySet(
    kind: MysterySetKind.luminous,
    label: 'The Luminous Mysteries',
    shortLabel: 'Luminous',
    days: 'Thursday',
    items: [
      Mystery(
        title: 'The Baptism in the Jordan',
        desc: 'Jesus is baptized by John; the Father proclaims Him His beloved Son.',
        quote: 'And behold a voice from heaven saying: This is my beloved Son, in whom I am well pleased.',
        ref: 'Matthew 3:17',
      ),
      Mystery(
        title: 'The Wedding at Cana',
        desc: "At Mary's request, Jesus performs His first public miracle.",
        quote: 'His mother saith to the waiters: Whatsoever he shall say to you, do ye.',
        ref: 'John 2:5',
      ),
      Mystery(
        title: 'The Proclamation of the Kingdom',
        desc: 'Jesus proclaims the Kingdom of God and calls all to conversion.',
        quote: 'The time is accomplished, and the kingdom of God is at hand. Repent, and believe the gospel.',
        ref: 'Mark 1:15',
      ),
      Mystery(
        title: 'The Transfiguration',
        desc: 'Jesus is transfigured in glory before Peter, James, and John.',
        quote:
            'A bright cloud overshadowed them. And lo a voice out of the cloud, saying: This is my beloved Son, in whom I am well pleased: hear ye him.',
        ref: 'Matthew 17:5',
      ),
      Mystery(
        title: 'The Institution of the Eucharist',
        desc: 'At the Last Supper, Jesus gives us His Body and Blood.',
        quote:
            'Jesus took bread and blessed and broke and gave to his disciples and said: Take ye and eat. This is my body.',
        ref: 'Matthew 26:26',
      ),
    ],
  ),
};

MysterySetKind suggestedForToday() {
  // DateTime.weekday: Mon=1..Sun=7
  final int w = DateTime.now().weekday;
  switch (w) {
    case DateTime.monday:
      return MysterySetKind.joyful;
    case DateTime.tuesday:
      return MysterySetKind.sorrowful;
    case DateTime.wednesday:
      return MysterySetKind.glorious;
    case DateTime.thursday:
      return MysterySetKind.luminous;
    case DateTime.friday:
      return MysterySetKind.sorrowful;
    case DateTime.saturday:
      return MysterySetKind.joyful;
    case DateTime.sunday:
    default:
      return MysterySetKind.glorious;
  }
}

// =========================================================================
// Step sequence
// =========================================================================

enum StepKind {
  intro,
  introHailMary,
  mysteryAnnounce,
  decade,
  hailMary,
  closing,
}

class RosaryStep {
  const RosaryStep({
    required this.kind,
    this.prayer,
    this.prayerName,
    this.mysteryIndex,
    this.hailMaryIndex,
    this.introIndex,
    this.phaseLabel,
  });
  final StepKind kind;
  final String? prayer;
  final String? prayerName;
  final int? mysteryIndex;
  final int? hailMaryIndex;
  final int? introIndex;
  final String? phaseLabel;
}

List<RosaryStep> buildSteps() {
  final List<RosaryStep> s = <RosaryStep>[];
  s.add(const RosaryStep(
    kind: StepKind.intro,
    prayer: Prayers.signOfCross,
    prayerName: 'Sign of the Cross',
    phaseLabel: 'Opening',
  ));
  s.add(const RosaryStep(
    kind: StepKind.intro,
    prayer: Prayers.apostlesCreed,
    prayerName: "The Apostles' Creed",
    phaseLabel: 'Profession of Faith',
  ));
  s.add(const RosaryStep(
    kind: StepKind.intro,
    prayer: Prayers.ourFather,
    prayerName: 'Our Father',
    phaseLabel: 'Opening Our Father',
  ));
  for (int i = 1; i <= 3; i++) {
    s.add(RosaryStep(
      kind: StepKind.introHailMary,
      prayer: Prayers.hailMary,
      prayerName: 'Hail Mary',
      introIndex: i,
      phaseLabel: 'For Faith, Hope, and Charity',
    ));
  }
  s.add(const RosaryStep(
    kind: StepKind.intro,
    prayer: Prayers.gloryBe,
    prayerName: 'Glory Be',
    phaseLabel: 'Opening Glory Be',
  ));

  for (int m = 0; m < 5; m++) {
    s.add(RosaryStep(kind: StepKind.mysteryAnnounce, mysteryIndex: m));
    s.add(RosaryStep(
      kind: StepKind.decade,
      prayer: Prayers.ourFather,
      prayerName: 'Our Father',
      mysteryIndex: m,
    ));
    for (int h = 1; h <= 10; h++) {
      s.add(RosaryStep(
        kind: StepKind.hailMary,
        prayer: Prayers.hailMary,
        prayerName: 'Hail Mary',
        mysteryIndex: m,
        hailMaryIndex: h,
      ));
    }
    s.add(RosaryStep(
      kind: StepKind.decade,
      prayer: Prayers.gloryBe,
      prayerName: 'Glory Be',
      mysteryIndex: m,
    ));
    s.add(RosaryStep(
      kind: StepKind.decade,
      prayer: Prayers.fatima,
      prayerName: 'Fatima Prayer',
      mysteryIndex: m,
    ));
  }

  s.add(const RosaryStep(
    kind: StepKind.closing,
    prayer: Prayers.hailHolyQueen,
    prayerName: 'Hail, Holy Queen',
    phaseLabel: 'Closing Prayer',
  ));
  s.add(const RosaryStep(
    kind: StepKind.closing,
    prayer: Prayers.signOfCross,
    prayerName: 'Sign of the Cross',
    phaseLabel: 'Closing',
  ));
  return s;
}

// =========================================================================
// Home screen
// =========================================================================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final MysterySetKind todayKind = suggestedForToday();
    final MysterySet todaySet = kMysteries[todayKind]!;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 16),
                  Text(
                    'The Holy Rosary',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Today: ${todaySet.label}',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: kGold.withValues(alpha: 0.45)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          '\u201CPray the Rosary every day, in order to '
                          'obtain peace for the world and the end of the war.\u201D',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontStyle: FontStyle.italic,
                                fontSize: 16,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '\u2014 Our Lady of the Rosary, Fatima, 13 May 1917',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: kAccent,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Each mystery pairs a Scripture passage from the '
                    'Douay\u2013Rheims Bible (Challoner Revision) \u2014 the '
                    'traditional English Catholic translation, published with '
                    'the imprimatur of James Cardinal Gibbons, Archbishop of '
                    'Baltimore (1899 edition).',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Choose the Mysteries',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: kInk),
                  ),
                  const SizedBox(height: 18),
                  GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 1.4,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: MysterySetKind.values.map((MysterySetKind k) {
                      final MysterySet set = kMysteries[k]!;
                      return MysteryCard(
                        set: set,
                        suggested: k == todayKind,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => PrayerScreen(setKind: k),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MysteryCard extends StatelessWidget {
  const MysteryCard({
    super.key,
    required this.set,
    required this.suggested,
    required this.onTap,
  });
  final MysterySet set;
  final bool suggested;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          elevation: 2,
          shadowColor: Colors.black26,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onTap,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: suggested ? kGold : Colors.black.withValues(alpha: 0.06),
                  width: suggested ? 2 : 1,
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    set.shortLabel,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    set.days,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (suggested)
          Positioned(
            top: -8,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: kGold,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'TODAY',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  letterSpacing: 0.8,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// =========================================================================
// Prayer screen
// =========================================================================

class PrayerScreen extends StatefulWidget {
  const PrayerScreen({super.key, required this.setKind});
  final MysterySetKind setKind;

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen> {
  late final List<RosaryStep> _steps;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _steps = buildSteps();
  }

  void _advance() {
    if (_index >= _steps.length - 1) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const CompleteScreen()),
      );
      return;
    }
    setState(() => _index++);
  }

  void _back() {
    if (_index == 0) return;
    setState(() => _index--);
  }

  void _restart() {
    showDialog<void>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        title: const Text('Restart the rosary?'),
        content: const Text('You will return to the very first prayer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              setState(() => _index = 0);
            },
            child: const Text('Restart'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final RosaryStep step = _steps[_index];
    final MysterySet set = kMysteries[widget.setKind]!;
    final double progress = _steps.length <= 1 ? 1 : _index / (_steps.length - 1);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kCream,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        title: Text(set.shortLabel, style: const TextStyle(color: kInk, fontSize: 16)),
        iconTheme: const IconThemeData(color: kInkSoft),
        actions: [
          IconButton(
            tooltip: 'Restart',
            icon: const Icon(Icons.refresh),
            onPressed: _restart,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              children: [
                _ProgressBar(progress: progress),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _MysteryBanner(set: set, step: step),
                        const SizedBox(height: 14),
                        if (step.kind == StepKind.hailMary)
                          _BeadCounter(current: step.hailMaryIndex ?? 0, total: 10),
                        if (step.kind == StepKind.hailMary) const SizedBox(height: 14),
                        _PrayerCard(step: step, set: set),
                      ],
                    ),
                  ),
                ),
                _ControlBar(
                  onBack: _index == 0 ? null : _back,
                  onNext: _advance,
                  isLast: _index == _steps.length - 1,
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.progress});
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(3),
        child: LinearProgressIndicator(
          value: progress.clamp(0.0, 1.0),
          minHeight: 4,
          backgroundColor: Colors.black.withValues(alpha: 0.08),
          valueColor: const AlwaysStoppedAnimation<Color>(kGold),
        ),
      ),
    );
  }
}

class _MysteryBanner extends StatelessWidget {
  const _MysteryBanner({required this.set, required this.step});
  final MysterySet set;
  final RosaryStep step;

  @override
  Widget build(BuildContext context) {
    String label;
    String title;
    if (step.mysteryIndex != null) {
      final Mystery m = set.items[step.mysteryIndex!];
      label = '${set.label} \u2014 Mystery ${step.mysteryIndex! + 1}';
      title = m.title;
    } else {
      label = set.label;
      title = step.phaseLabel ?? '';
    }
    return Column(
      children: [
        const SizedBox(height: 6),
        Text(label, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 4),
        Text(title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium),
      ],
    );
  }
}

class _BeadCounter extends StatelessWidget {
  const _BeadCounter({required this.current, required this.total});
  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: List<Widget>.generate(total, (int i) {
        final int n = i + 1;
        final bool filled = n <= current;
        final bool isCurrent = n == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: isCurrent ? 22 : 16,
          height: isCurrent ? 22 : 16,
          decoration: BoxDecoration(
            color: filled ? kAccent : Colors.transparent,
            shape: BoxShape.circle,
            border: Border.all(color: filled ? kAccent : kBead, width: 2),
            boxShadow: isCurrent
                ? [BoxShadow(color: kGold.withValues(alpha: 0.45), blurRadius: 0, spreadRadius: 3)]
                : null,
          ),
        );
      }),
    );
  }
}

class _PrayerCard extends StatelessWidget {
  const _PrayerCard({required this.step, required this.set});
  final RosaryStep step;
  final MysterySet set;

  @override
  Widget build(BuildContext context) {
    if (step.kind == StepKind.mysteryAnnounce) {
      final Mystery m = set.items[step.mysteryIndex!];
      return Container(
        padding: const EdgeInsets.fromLTRB(22, 20, 22, 22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: const Border(top: BorderSide(color: kGold, width: 3)),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 14, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Scripture',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18)),
            const SizedBox(height: 10),
            Text(m.desc, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.fromLTRB(14, 6, 10, 6),
              decoration: const BoxDecoration(
                border: Border(left: BorderSide(color: kGold, width: 3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '\u201C${m.quote}\u201D',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '\u2014 ${m.ref}   (Douay-Rheims)',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Center(
              child: Text(
                'Meditate briefly, then continue.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      );
    }

    String? counterText;
    if (step.kind == StepKind.hailMary) {
      counterText = 'HAIL MARY ${step.hailMaryIndex} OF 10';
    } else if (step.kind == StepKind.introHailMary) {
      counterText = 'HAIL MARY ${step.introIndex} OF 3';
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: const Border(top: BorderSide(color: kGold, width: 3)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 14, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(step.prayerName ?? '', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 14),
          Text(step.prayer ?? '', style: Theme.of(context).textTheme.bodyLarge),
          if (counterText != null) ...[
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                counterText,
                style: const TextStyle(color: kInkSoft, fontSize: 12, letterSpacing: 1.2),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ControlBar extends StatelessWidget {
  const _ControlBar({required this.onBack, required this.onNext, required this.isLast});
  final VoidCallback? onBack;
  final VoidCallback onNext;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: onBack,
              style: OutlinedButton.styleFrom(
                foregroundColor: kInkSoft,
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: BorderSide(color: Colors.black.withValues(alpha: 0.12)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('\u2190  Back'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: FilledButton(
              onPressed: onNext,
              style: FilledButton.styleFrom(
                backgroundColor: kAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              child: Text(isLast ? 'Finish \u2713' : 'Next  \u2192'),
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================================
// Complete screen
// =========================================================================

class CompleteScreen extends StatelessWidget {
  const CompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Container(
                padding: const EdgeInsets.fromLTRB(28, 36, 28, 30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: const Border(top: BorderSide(color: kGold, width: 3)),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 14, offset: const Offset(0, 4))],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Rosary Complete',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: kInk)),
                    const SizedBox(height: 18),
                    Text(
                      '\u201CThrough the Rosary we obtain everything we ask of Jesus.\u201D',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '\u2014 St. Pio of Pietrelcina',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
                          (Route<dynamic> route) => false,
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: kAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Pray Again'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
