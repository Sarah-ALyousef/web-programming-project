import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const FirstAidApp());

class FirstAidApp extends StatelessWidget {
  const FirstAidApp({super.key});

  static const Color primaryRed = Color(0xFFC62828);
  static const Color softPink = Color(0xFFFDECEF);
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color warningBg = Color(0xFFFFF8E1);
  static const Color warningBorder = Color(0xFFFFB300);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'First Aid',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryRed,
          primary: primaryRed,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
        useMaterial3: true,
      ),
      home: const MainShellScreen(),
    );
  }
}

class FirstAidCategory {
  final String id;
  final String title;
  final String emoji;
  final String subtitle;

  const FirstAidCategory({
    required this.id,
    required this.title,
    required this.emoji,
    required this.subtitle,
  });
}

class FirstAidCondition {
  final String id;
  final String categoryId;
  final String title;
  final String subtitle;
  final String summary;
  final List<String> keywords;
  final List<String> steps;
  final String warning;

  const FirstAidCondition({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.subtitle,
    required this.summary,
    required this.keywords,
    required this.steps,
    required this.warning,
  });
}

class FirstAidData {
  static const List<FirstAidCategory> categories = [
    FirstAidCategory(
      id: 'bleeding',
      title: 'Bleeding',
      emoji: '🩸',
      subtitle: 'First aid for cuts and bleeding',
    ),
    FirstAidCategory(
      id: 'burns',
      title: 'Burns',
      emoji: '🔥',
      subtitle: 'First aid for different types of burns',
    ),
    FirstAidCategory(
      id: 'choking',
      title: 'Choking',
      emoji: '🫁',
      subtitle: 'Help for airway obstruction',
    ),
    FirstAidCategory(
      id: 'fractures',
      title: 'Fractures',
      emoji: '🦴',
      subtitle: 'First aid for suspected broken bones',
    ),
    FirstAidCategory(
      id: 'fainting',
      title: 'Fainting',
      emoji: '😵‍💫',
      subtitle: 'What to do when someone faints',
    ),
    FirstAidCategory(
      id: 'cpr',
      title: 'CPR',
      emoji: '❤️',
      subtitle: 'Cardiopulmonary resuscitation',
    ),
  ];

  static const List<FirstAidCondition> conditions = [
    FirstAidCondition(
      id: 'minor-bleeding',
      categoryId: 'bleeding',
      title: 'Minor Bleeding',
      subtitle: 'First aid for small cuts and wounds',
      summary: 'Basic care for a small wound when bleeding is not severe.',
      keywords: ['bleeding', 'blood', 'cut', 'wound', 'minor'],
      steps: [
        'Make sure the area is safe before approaching the injured person.',
        'Wash or sanitize your hands and use disposable gloves if available.',
        'Apply gentle, direct pressure to the wound with clean gauze or cloth.',
        'When bleeding stops, cover the wound with a clean dressing.',
        'Seek medical advice if the wound is deep, dirty, infected, or does not stop bleeding.',
      ],
      warning:
          'Get urgent medical help for heavy bleeding, a deep wound, an embedded object, or signs of shock. Do not remove an object embedded in the wound.',
    ),
    FirstAidCondition(
      id: 'severe-bleeding',
      categoryId: 'bleeding',
      title: 'Severe Bleeding',
      subtitle: 'Urgent care for heavy or life-threatening bleeding',
      summary:
          'Severe bleeding is an emergency and needs immediate professional help.',
      keywords: ['bleeding', 'blood', 'severe', 'heavy', 'hemorrhage'],
      steps: [
        'Check that the scene is safe and call emergency services immediately.',
        'Put on gloves or use a clean barrier if available.',
        'Apply firm, continuous direct pressure to the bleeding area with clean gauze or cloth.',
        'Keep pressure on the wound while waiting for emergency responders.',
        'If trained and equipped, follow your training for a tourniquet or wound packing when appropriate.',
      ],
      warning:
          'Do not delay emergency help. Do not remove soaked dressings; add more material and continue firm pressure. Use a tourniquet only if trained or directed by emergency services.',
    ),
    FirstAidCondition(
      id: 'minor-burns',
      categoryId: 'burns',
      title: 'Minor Burns',
      subtitle: 'First aid for small, superficial burns',
      summary: 'A minor burn may cause redness, pain, and mild swelling.',
      keywords: ['burn', 'burns', 'minor', 'heat', 'scald'],
      steps: [
        'Move away from the heat source and make sure the area is safe.',
        'Cool the burn under cool (not freezing) running water for 10 to 15 minutes.',
        'Gently remove jewellery or tight items near the burn before swelling begins, if they are not stuck.',
        'Cover the burn with a clean, damp sterile dressing or a cool clean cloth.',
        'Get medical advice if the burn is large, worsening, infected, or you are unsure about its severity.',
      ],
      warning:
          'Do not use ice, butter, toothpaste, oils, or creams on the burn. Do not burst blisters or remove clothing stuck to the skin.',
    ),
    FirstAidCondition(
      id: 'severe-burns',
      categoryId: 'burns',
      title: 'Severe Burns',
      subtitle: 'Urgent care for deep, large, or serious burns',
      summary:
          'Large, deep, chemical, electrical, or facial burns need urgent medical assessment.',
      keywords: ['burn', 'burns', 'severe', 'deep', 'large', 'blister'],
      steps: [
        'Call emergency services and move the person away from danger if it is safe.',
        'Check responsiveness and breathing; follow the emergency call handler instructions.',
        'Remove jewellery and loose clothing near the burn only if it is not stuck to the skin.',
        'Cover the burn loosely with a clean, non-fluffy sterile dressing or clean cloth.',
        'Keep the person warm and stay with them until help arrives.',
      ],
      warning:
          'Do not cool large burns with prolonged cold-water immersion. Do not remove stuck clothing, apply creams or ice, or delay emergency care.',
    ),
    FirstAidCondition(
      id: 'chemical-burns',
      categoryId: 'burns',
      title: 'Chemical Burns',
      subtitle: 'First aid after contact with a harmful chemical',
      summary:
          'Chemical exposure can damage skin and eyes. Protect yourself from contact with the substance.',
      keywords: ['chemical', 'burn', 'burns', 'acid', 'alkali', 'eye'],
      steps: [
        'Protect yourself and avoid touching the chemical with bare hands.',
        'Call emergency services or a poison information service for urgent guidance.',
        'If safe, remove contaminated clothing and jewellery while avoiding contact with the chemical.',
        'For skin exposure, rinse the affected area with plenty of cool running water while following emergency guidance.',
        'If the eyes are exposed, rinse gently with clean running water and seek urgent medical care.',
      ],
      warning:
          'Do not try to neutralize a chemical with another chemical. Do not apply creams or ointments. Follow the product label and emergency professionals’ instructions.',
    ),
    FirstAidCondition(
      id: 'mild-choking',
      categoryId: 'choking',
      title: 'Mild Choking',
      subtitle: 'The person can cough, speak, or breathe',
      summary: 'A person with an effective cough may still be moving air.',
      keywords: ['choking', 'cough', 'airway', 'mild'],
      steps: [
        'Encourage the person to keep coughing.',
        'Stay with the person and watch for worsening breathing or inability to speak.',
        'Do not give food or drink while the person is choking.',
        'If the cough becomes ineffective or breathing worsens, treat it as severe choking.',
        'Call emergency services if the obstruction does not clear or the person deteriorates.',
      ],
      warning:
          'Do not perform back blows or abdominal thrusts while the person has an effective cough. Guidance differs for infants, children, and pregnant people.',
    ),
    FirstAidCondition(
      id: 'severe-choking',
      categoryId: 'choking',
      title: 'Severe Choking',
      subtitle: 'The person cannot speak, cough effectively, or breathe',
      summary: 'Severe choking is life-threatening. Call for help immediately.',
      keywords: ['choking', 'airway', 'severe', 'cannot breathe'],
      steps: [
        'Ask someone to call emergency services; if alone, call as soon as possible.',
        'For a conscious adult, give up to 5 firm back blows between the shoulder blades.',
        'If the blockage remains, give up to 5 abdominal thrusts, if appropriate for the person.',
        'Alternate 5 back blows and 5 abdominal thrusts until the blockage clears or the person becomes unresponsive.',
        'If the person becomes unresponsive, lower them safely and begin CPR according to dispatcher instructions and your training.',
      ],
      warning:
          'This general sequence is for adults. Infants, children, pregnant people, and people with larger bodies need modified techniques. Follow the emergency call handler.',
    ),
    FirstAidCondition(
      id: 'suspected-fracture',
      categoryId: 'fractures',
      title: 'Suspected Fracture',
      subtitle: 'First aid for a possible broken bone',
      summary:
          'Pain, swelling, bruising, or deformity may indicate a fracture.',
      keywords: ['fracture', 'fractures', 'broken', 'bone', 'injury'],
      steps: [
        'Make sure the scene is safe and call for medical help if the injury is serious.',
        'Ask the person to keep still and support the injured part in the position found.',
        'Do not try to straighten the limb or push a bone back into place.',
        'Apply a wrapped cold pack near the injury if available, without pressing on a deformity or open wound.',
        'Monitor the person and arrange urgent medical assessment.',
      ],
      warning:
          'Call emergency services for an open fracture, severe pain, major bleeding, numbness, a cold or pale limb, or suspected neck, back, hip, or pelvic injury. Avoid unnecessary movement.',
    ),
    FirstAidCondition(
      id: 'open-fracture',
      categoryId: 'fractures',
      title: 'Open Fracture',
      subtitle: 'A fracture with a wound near the injured bone',
      summary:
          'An open fracture is an emergency because the wound may be contaminated and bleeding.',
      keywords: ['open fracture', 'fracture', 'broken bone', 'bleeding'],
      steps: [
        'Call emergency services immediately.',
        'Do not move the injured limb or attempt to straighten the bone.',
        'If there is bleeding, apply pressure around the wound, not directly onto an exposed bone.',
        'Cover the wound with a sterile dressing or clean cloth without pushing anything into it.',
        'Keep the person still and warm while waiting for emergency responders.',
      ],
      warning:
          'Never push exposed bone back into the wound. Do not give food or drink if surgery may be needed; follow emergency professionals’ advice.',
    ),
    FirstAidCondition(
      id: 'fainting',
      categoryId: 'fainting',
      title: 'Fainting',
      subtitle: 'First aid for a brief loss of consciousness',
      summary:
          'Fainting is a short loss of consciousness. Check that the person recovers and is breathing normally.',
      keywords: ['faint', 'fainting', 'dizzy', 'collapse', 'unconscious'],
      steps: [
        'Help the person lie flat and protect them from nearby hazards.',
        'Check responsiveness and breathing.',
        'If they are breathing normally and there is no suspected injury, keep them lying down and monitor them.',
        'When they feel better, help them sit up slowly; do not let them stand suddenly.',
        'Seek medical assessment, especially if this is the first episode or symptoms persist.',
      ],
      warning:
          'Call emergency services if the person does not wake promptly, has abnormal breathing, chest pain, a seizure, serious injury, or faints during exercise. If not breathing normally, start CPR and follow dispatcher instructions.',
    ),
    FirstAidCondition(
      id: 'adult-cpr',
      categoryId: 'cpr',
      title: 'Adult CPR',
      subtitle:
          'Emergency response for an unresponsive adult not breathing normally',
      summary:
          'CPR is an emergency skill. Call for help and follow the dispatcher’s instructions.',
      keywords: [
        'cpr',
        'cardiac arrest',
        'heart',
        'not breathing',
        'resuscitation'
      ],
      steps: [
        'Check that the scene is safe, tap the person, and shout to check responsiveness.',
        'If unresponsive and not breathing normally, call emergency services and ask someone to get an AED.',
        'Place the person on their back on a firm, flat surface.',
        'Begin chest compressions in the centre of the chest, hard and fast, following dispatcher guidance and your CPR training.',
        'Use an AED as soon as available and follow its voice prompts until help arrives.',
      ],
      warning:
          'CPR training is strongly recommended. Compression technique and rescue breaths differ for adults, children, and infants. Follow the emergency dispatcher and AED instructions.',
    ),
    FirstAidCondition(
      id: 'head-injury',
      categoryId: 'emergency',
      title: 'Head Injury',
      subtitle: 'First aid for a suspected head injury',
      summary:
          'A head injury may be serious, especially after a strong impact or when symptoms worsen.',
      keywords: [
        'head injury',
        'head',
        'concussion',
        'hit head',
        'fall',
        'bleeding'
      ],
      steps: [
        'Make sure the scene is safe and call emergency services if the injury is serious.',
        'Ask the person to stay still and avoid moving their head or neck unnecessarily.',
        'Check responsiveness and breathing, and monitor for any change.',
        'If there is bleeding, use a clean dressing and apply gentle pressure around the wound, unless you suspect a skull injury.',
        'Stay with the person and follow the emergency call handler’s instructions until help arrives.',
      ],
      warning:
          'Call emergency services immediately for loss of consciousness, repeated vomiting, seizure, worsening headache, confusion, weakness, unequal pupils, fluid or blood from the ears or nose, or suspected neck injury. Do not move the person unless there is immediate danger.',
    ),
  ];

  static List<FirstAidCondition> conditionsFor(String categoryId) {
    return conditions.where((item) => item.categoryId == categoryId).toList();
  }

  static FirstAidCondition? conditionById(String id) {
    for (final item in conditions) {
      if (item.id == id) return item;
    }
    return null;
  }

  static List<FirstAidCondition> search(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return [];
    return conditions.where((item) {
      final searchable = [
        item.title,
        item.subtitle,
        item.summary,
        ...item.keywords,
      ].join(' ').toLowerCase();
      return searchable.contains(normalized);
    }).toList();
  }
}

Future<void> callEmergencyNumber(BuildContext context, String number) async {
  final uri = Uri(scheme: 'tel', path: number);
  try {
    final launched = await launchUrl(uri);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open the phone app.')),
      );
    }
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Unable to start the call on this device.')),
      );
    }
  }
}

void showEmergencyCallDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Row(
        children: [
          Icon(Icons.call, color: FirstAidApp.primaryRed),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Choose Emergency Number',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      content: const Text(
        '997 is the ambulance number. 911 is the unified emergency number in supported regions. Choose the appropriate local service.',
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(dialogContext);
            callEmergencyNumber(context, '997');
          },
          child: const Text(
            '997 - Ambulance',
            style: TextStyle(
              color: FirstAidApp.primaryRed,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: FirstAidApp.primaryRed,
            foregroundColor: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(dialogContext);
            callEmergencyNumber(context, '911');
          },
          child: const Text('911 - Unified Emergency'),
        ),
      ],
    ),
  );
}

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _selectedIndex = 0;

  void _goToTab(int index) => setState(() => _selectedIndex = index);

  void _openEmergencyScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const EmergencyAssistanceTemplateScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeTemplateScreen(
        onOpenCategoriesTab: () => _goToTab(1),
        onOpenSearchTab: () => _goToTab(2),
        onOpenEmergencyScreen: _openEmergencyScreen,
        onOpenAboutTab: () => _goToTab(3),
      ),
      const CategoriesTemplateScreen(),
      const SearchTemplateScreen(),
      const AboutTemplateScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: FirstAidApp.primaryRed,
        unselectedItemColor: Colors.grey[700],
        onTap: _goToTab,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            activeIcon: Icon(Icons.grid_view),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            activeIcon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            activeIcon: Icon(Icons.info),
            label: 'About',
          ),
        ],
      ),
    );
  }
}

class HomeTemplateScreen extends StatelessWidget {
  final VoidCallback onOpenCategoriesTab;
  final VoidCallback onOpenSearchTab;
  final VoidCallback onOpenEmergencyScreen;
  final VoidCallback onOpenAboutTab;

  const HomeTemplateScreen({
    super.key,
    required this.onOpenCategoriesTab,
    required this.onOpenSearchTab,
    required this.onOpenEmergencyScreen,
    required this.onOpenAboutTab,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),
          const Icon(Icons.add_box, color: FirstAidApp.primaryRed, size: 42),
          const SizedBox(height: 8),
          const Text(
            'First Aid',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Be Prepared • Act Safely • Save Lives',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          InkWell(
            onTap: onOpenSearchTab,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: FirstAidApp.lightGrey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Search for a condition...',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                  Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _ActionCardTemplate(
            emoji: '🩺',
            title: 'First Aid Categories',
            subtitle: 'Browse first aid categories',
            backgroundColor: FirstAidApp.lightGrey,
            onTap: onOpenCategoriesTab,
          ),
          const SizedBox(height: 12),
          _ActionCardTemplate(
            emoji: '🚨',
            title: 'Emergency Assistance',
            subtitle: 'Emergency numbers and immediate guidance',
            backgroundColor: FirstAidApp.softPink,
            onTap: onOpenEmergencyScreen,
          ),
          const SizedBox(height: 12),
          _ActionCardTemplate(
            emoji: 'ℹ️',
            title: 'About',
            subtitle: 'App information, usage guide and disclaimer',
            backgroundColor: FirstAidApp.lightGrey,
            onTap: onOpenAboutTab,
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: FirstAidApp.primaryRed,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => showEmergencyCallDialog(context),
            icon: const Icon(Icons.call),
            label: const Text(
              'Emergency Call (997 | 911)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Educational guidance only. In an emergency, contact emergency services.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _ActionCardTemplate extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Color backgroundColor;
  final VoidCallback onTap;

  const _ActionCardTemplate({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.backgroundColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: FirstAidApp.softPink,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(emoji, style: const TextStyle(fontSize: 22)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey[700], fontSize: 13),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

class CategoriesTemplateScreen extends StatelessWidget {
  const CategoriesTemplateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('First Aid Categories')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Text(
              'Choose a category to view first aid instructions.',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              itemCount: FirstAidData.categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.55,
              ),
              itemBuilder: (context, index) {
                final item = FirstAidData.categories[index];
                return InkWell(
                  onTap: () {
                    // If this category has only one condition, open its
                    // instructions directly instead of showing a one-item list.
                    final conditions = FirstAidData.conditionsFor(item.id);

                    if (conditions.length == 1) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => StepsTemplateScreen(
                            condition: conditions.first,
                          ),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MedicalConditionsTemplateScreen(
                            category: item,
                          ),
                        ),
                      );
                    }
                  },
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: FirstAidApp.lightGrey,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        categorySymbol(item.id, 30),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        Icon(Icons.chevron_right, color: Colors.grey[600]),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

Widget categorySymbol(String id, double size) {
  const symbols = {
    'bleeding': '🩸',
    'burns': '🔥',
    'choking': '🫁',
    'fractures': '🦴',
    'fainting': '😵',
    'cpr': '❤️',
    'head-injury': '🧠',
  };
  return Text(
    symbols[id] ?? '🩺',
    style: TextStyle(fontSize: size),
    textAlign: TextAlign.center,
  );
}

class MedicalConditionsTemplateScreen extends StatelessWidget {
  final FirstAidCategory category;

  const MedicalConditionsTemplateScreen({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final items = FirstAidData.conditionsFor(category.id);
    return Scaffold(
      appBar: AppBar(title: Text(category.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            category.title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'Select a condition to view first aid information.',
            style: TextStyle(color: Colors.grey[700]),
          ),
          const SizedBox(height: 16),
          if (items.isEmpty)
            const Text('No conditions are currently available.')
          else
            ...items.map(
              (condition) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ConditionTile(
                  condition: condition,
                  categoryId: category.id,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ConditionTile extends StatelessWidget {
  final FirstAidCondition condition;
  final String categoryId;

  const _ConditionTile({
    required this.condition,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => StepsTemplateScreen(condition: condition),
          ),
        );
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: FirstAidApp.lightGrey,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            categorySymbol(categoryId, 26),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    condition.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    condition.subtitle,
                    style: TextStyle(color: Colors.grey[700], fontSize: 12),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

class StepsTemplateScreen extends StatelessWidget {
  final FirstAidCondition condition;

  const StepsTemplateScreen({
    super.key,
    required this.condition,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('First Aid Instructions')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            condition.title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            condition.summary,
            style: TextStyle(color: Colors.grey[700], height: 1.4),
          ),
          const SizedBox(height: 18),
          const Text(
            'First Aid Steps',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...List.generate(
            condition.steps.length,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: StepInstructionCardTemplate(
                stepNumber: index + 1,
                stepTitle: 'Step ${index + 1}',
                stepDescription: condition.steps[index],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: FirstAidApp.warningBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: FirstAidApp.warningBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: FirstAidApp.warningBorder,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Important Warning',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(condition.warning, style: const TextStyle(height: 1.4)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: FirstAidApp.softPink,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: FirstAidApp.primaryRed.withValues(alpha: 0.35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Emergency Assistance',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: FirstAidApp.primaryRed,
                  ),
                ),
                const SizedBox(height: 4),
                const Text('Ambulance: 997 | Unified emergency: 911'),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: FirstAidApp.primaryRed,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () => showEmergencyCallDialog(context),
                    icon: const Icon(Icons.call),
                    label: const Text('Emergency Call'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'This information is for education and does not replace certified first aid training or professional medical care.',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class StepInstructionCardTemplate extends StatelessWidget {
  final int stepNumber;
  final String stepTitle;
  final String stepDescription;

  const StepInstructionCardTemplate({
    super.key,
    required this.stepNumber,
    required this.stepTitle,
    required this.stepDescription,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: FirstAidApp.lightGrey,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: FirstAidApp.primaryRed,
            child: Text(
              '$stepNumber',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stepTitle,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stepDescription,
                  style: TextStyle(color: Colors.grey[800], height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EmergencyAssistanceTemplateScreen extends StatelessWidget {
  const EmergencyAssistanceTemplateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emergencyConditions = [
      ('cpr', 'CPR', 'adult-cpr'),
      ('choking', 'Choking', 'severe-choking'),
      ('bleeding', 'Severe Bleeding', 'severe-bleeding'),
      ('burns', 'Severe Burns', 'severe-burns'),
      ('fractures', 'Fracture', 'open-fracture'),
      ('head-injury', 'Head Injury', 'head-injury'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Assistance')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: FirstAidApp.softPink,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Row(
              children: [
                Text('🚨', style: TextStyle(fontSize: 26)),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Need Emergency Help?',
                        style: TextStyle(
                          color: FirstAidApp.primaryRed,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        'Call emergency services immediately in a serious medical situation.',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Expanded(
                child: _EmergencyNumberBox(
                  number: '997',
                  label: 'Ambulance',
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: _EmergencyNumberBox(
                  number: '911',
                  label: 'Unified Emergency',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: FirstAidApp.primaryRed,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => showEmergencyCallDialog(context),
              icon: const Icon(Icons.call),
              label: const Text(
                'Call Emergency Services',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Common Emergency Conditions',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: emergencyConditions.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.05,
            ),
            itemBuilder: (context, index) {
              final item = emergencyConditions[index];
              return InkWell(
                onTap: () {
                  final condition = FirstAidData.conditionById(item.$3);
                  if (condition != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StepsTemplateScreen(
                          condition: condition,
                        ),
                      ),
                    );
                  }
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: FirstAidApp.lightGrey,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      categorySymbol(item.$1, 24),
                      const SizedBox(height: 6),
                      Text(
                        item.$2,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: FirstAidApp.lightGrey,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Immediate First Aid Guidance',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 6),
                Text(
                  'Check that the scene is safe. Check responsiveness and breathing. Call emergency services when needed and follow the call handler’s instructions. Stay with the person if it is safe to do so.',
                  style: TextStyle(color: Colors.black87, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmergencyNumberBox extends StatelessWidget {
  final String number;
  final String label;

  const _EmergencyNumberBox({
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => callEmergencyNumber(context, number),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: FirstAidApp.lightGrey,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            const Icon(Icons.call, color: FirstAidApp.primaryRed),
            const SizedBox(height: 4),
            Text(
              number,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[700], fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class SearchTemplateScreen extends StatefulWidget {
  const SearchTemplateScreen({super.key});

  @override
  State<SearchTemplateScreen> createState() => _SearchTemplateScreenState();
}

class _SearchTemplateScreenState extends State<SearchTemplateScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  @override
  Widget build(BuildContext context) {
    final results = FirstAidData.search(_query);
    final hasQuery = _query.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Search First Aid')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Type a keyword (e.g., burn, cpr, choking)...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: hasQuery
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: _clearSearch,
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (!hasQuery)
            const Text(
              'Search for a condition to view first aid instructions.',
              style: TextStyle(color: Colors.grey),
            )
          else if (results.isNotEmpty) ...[
            Text(
              'Results (${results.length})',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),
            ...results.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StepsTemplateScreen(condition: item),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: FirstAidApp.lightGrey,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: FirstAidApp.softPink,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.medical_services_outlined,
                            color: FirstAidApp.primaryRed,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                item.subtitle,
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right, color: Colors.grey),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ] else
            Container(
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              decoration: BoxDecoration(
                color: FirstAidApp.lightGrey,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.search_off,
                    size: 48,
                    color: FirstAidApp.primaryRed,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'No Results Found',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'No matching result found for "$_query".',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: _clearSearch,
                    child: const Text('Try Another Keyword'),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class AboutTemplateScreen extends StatelessWidget {
  const AboutTemplateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _AboutBlockTemplate(
            title: 'About the App',
            body:
                'First Aid is an educational mobile application that provides basic information about common emergencies and first aid topics.',
          ),
          SizedBox(height: 12),
          _AboutBlockTemplate(
            title: 'How to Use',
            body:
                'Choose a category, select a condition, and read the numbered first aid steps. You can also search for a condition or open Emergency Assistance to access emergency numbers.',
          ),
          SizedBox(height: 12),
          _AboutBlockTemplate(
            title: 'Medical Disclaimer',
            body:
                'This app is for educational purposes only. It does not replace professional medical advice, emergency services, or certified first aid training. In a serious emergency, call the appropriate emergency number and follow the call handler’s instructions.',
          ),
          SizedBox(height: 12),
          _AboutBlockTemplate(
            title: 'Version',
            body: 'First Aid App - Student Project Version 1.0',
          ),
        ],
      ),
    );
  }
}

class _AboutBlockTemplate extends StatelessWidget {
  final String title;
  final String body;

  const _AboutBlockTemplate({
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: FirstAidApp.lightGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(body, style: TextStyle(color: Colors.grey[700], height: 1.4)),
        ],
      ),
    );
  }
}
