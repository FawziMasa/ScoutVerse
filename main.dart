// ignore_for_file: deprecated_member_use, use_build_context_synchronously, curly_braces_in_flow_control_structures, no_leading_underscores_for_local_identifiers
import 'package:flutter/material.dart';

// Adjusted font sizes and styles for better readability in Leadership Challenges
void main() {
  runApp(const ScoutVerseApp());
}

/*
  ScoutVerse - Single File (main.dart)
  - Dynamic ChallengeDetailPage
  - Interactive checklist with check/uncheck all
  - Mark completed with confirmation
  - Immediate navigation, no delays
  - Overview updates when challenge marked completed
*/

class ScoutVerseApp extends StatelessWidget {
  const ScoutVerseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ScoutVerse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFF0D47A1),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xE6FFFFFF),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          labelStyle: const TextStyle(color: Colors.black87),
          prefixStyle: const TextStyle(color: Colors.black54),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1976D2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
          labelLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          bodyLarge: TextStyle(color: Colors.black87, fontSize: 16),
        ),
      ),
      home: const LoginPage(),
    );
  }
}

// ----------------------- MODELS -----------------------

class Challenge {
  final String id;
  final String title;
  final String shortDescription;
  final String imageUrl;
  final String hardTask; // creative hard task description
  final List<String> subtasks;
  final List<String> materials;
  final List<String> tips;
  bool completed;

  Challenge({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.imageUrl,
    required this.hardTask,
    required this.subtasks,
    required this.materials,
    required this.tips,
    this.completed = false,
  });

  Challenge copyWith({bool? completed}) {
    return Challenge(
      id: id,
      title: title,
      shortDescription: shortDescription,
      imageUrl: imageUrl,
      hardTask: hardTask,
      subtasks: subtasks,
      materials: materials,
      tips: tips,
      completed: completed ?? this.completed,
    );
  }
}

// ----------------------- LOGIN PAGE -----------------------

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';
  bool isLoading = false;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        isLoading = true;
      });

      // Simulate a short login and then navigate to Qiyadeh Hub.
      Future.delayed(const Duration(milliseconds: 800), () {
        if (!mounted) return;
        setState(() {
          isLoading = false;
        });
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const QiyadehHub()),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 80),
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0D47A1), Color(0xFF1565C0)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Scout Logo/Icon
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0x26FFFFFF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.emoji_flags,
                  color: Colors.white,
                  size: 110,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Welcome to ScoutVerse',
                style: theme.textTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      style: const TextStyle(color: Colors.black87),
                      decoration: const InputDecoration(
                        labelText: 'Email or Username',
                        prefixIcon: Icon(Icons.person),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email or username';
                        }
                        return null;
                      },
                      onSaved: (value) => email = value!.trim(),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      obscureText: true,
                      style: const TextStyle(color: Colors.black87),
                      decoration: const InputDecoration(
                        labelText: 'Password',
                        prefixIcon: Icon(Icons.lock),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                      onSaved: (value) => password = value!.trim(),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _submit,
                        child: isLoading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 3,
                                ),
                              )
                            : const Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              TextButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      String email = '';
                      return AlertDialog(
                        title: const Text('Forgot Password'),
                        content: TextField(
                          decoration: const InputDecoration(
                            labelText: 'Enter your email',
                          ),
                          onChanged: (value) {
                            email = value.trim();
                          },
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              if (email.isNotEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Password reset link sent to $email',
                                    ),
                                  ),
                                );
                                Navigator.of(context).pop();
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Please enter a valid email'),
                                  ),
                                );
                              }
                            },
                            child: const Text('Submit'),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: const Text(
                  'Forgot Password?',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ----------------------- QIYADEH HUB -----------------------

class QiyadehHub extends StatefulWidget {
  const QiyadehHub({super.key});

  @override
  State<QiyadehHub> createState() => _QiyadehHubState();
}

class _QiyadehHubState extends State<QiyadehHub> {
  int _selectedIndex = 0;

  // We'll create a list of challenges centrally here and keep it in state so updates reflect immediately.
  late List<Challenge> _challenges;

  @override
  void initState() {
    super.initState();
    _challenges = _createInitialChallenges();
  }

  List<Challenge> _createInitialChallenges() {
    return [
      Challenge(
        id: 'team_building',
        title: 'Team Building Exercise',
        shortDescription:
            'Lead your team through trust-building and communication challenges.',
        imageUrl: 'https://picsum.photos/id/1016/800/400',
        hardTask:
            'Design and execute a 24-hour “Survive & Serve” micro-expedition: no phones, a tight budget, and a community service deliverable at the end.',
        subtasks: [
          'Plan route and schedule (with contingency)',
          'Assign roles and rotate leaders every 3 hours',
          'Run a trust fall session with a reflection circle',
          'Complete a 1-hour community service task at site',
          'Document with at least 10 photos and one 2-minute reflection video',
          'Present lessons learned to the troop within 48 hours',
        ],
        materials: [
          'First-Aid kit',
          'Maps & compass',
          'Notebook',
          'Charged power-bank',
        ],
        tips: [
          'Rotate leadership to expose weaknesses and strengths.',
          'Small debriefs every 6 hours prevent big conflicts.',
          'Use low-tech solutions first (paper maps, chalk signals).',
        ],
        completed: true,
      ),
      Challenge(
        id: 'camp_setup',
        title: 'Camp Setup Challenge',
        shortDescription:
            'Organize and set up a campsite using sustainable practices.',
        imageUrl: 'https://picsum.photos/id/1003/800/400',
        hardTask:
            'Setup an eco-mini-base: build shelters using only locally-sourced natural materials and a single roll of tarp. Leave no trace, and create a solar-cooker dinner for your troop.',
        subtasks: [
          'Survey site and mark low-impact zones',
          'Gather sustainable local materials (sticks, leaves) only',
          'Erect at least 2 shelters (sleeping + common space)',
          'Construct a simple solar cooker and cook a snack',
          'Design a composting toilet plan (mock or real)',
          'Run a “leave no trace” inspection and checklist',
          'Create a short guide on sustainable camping for new scouts',
        ],
        materials: [
          'Single tarp',
          'Rope',
          'Small saw',
          'Tarp stakes',
          'Tape measure',
        ],
        tips: [
          'Use natural friction knots for temporary structures.',
          'A reflective blanket can boost a solar cooker on cloudy days.',
          'Teach younger scouts knots while building shelters — multi-task learning.',
        ],
      ),
      Challenge(
        id: 'first_aid',
        title: 'First Aid Basics',
        shortDescription:
            'Complete first aid training and demonstrate essential skills.',
        imageUrl: 'https://picsum.photos/id/1011/800/400',
        hardTask:
            'Run a 2-hour simulated emergency drill (injured hiker, heatstroke, broken limb) with volunteers and timed responses. Record pulse-to-treatment times.',
        subtasks: [
          'Prepare a scenario and roles (victim, responder, reporter)',
          'Build an improvised stretcher in under 6 minutes',
          'Practice CPR on a dummy for 3 cycles',
          'Treat simulated heat exhaustion with cooling protocol',
          'Document timings and produce an improvement plan',
        ],
        materials: ['CPR dummy (or substitute)', 'First aid kit', 'Stopwatch'],
        tips: [
          'Practice wound dressing until it becomes second nature.',
          'Tracking times gives measurable improvement data.',
        ],
      ),
      Challenge(
        id: 'navigation',
        title: 'Navigation Skills',
        shortDescription: 'Use maps and compass to find your way in the wild.',
        imageUrl: 'https://picsum.photos/id/1018/800/400',
        hardTask:
            'Organize a low-visibility navigation race: teams navigate at night with only compass and pre-drawn bearings. Each team must find 7 checkpoints and return before dawn.',
        subtasks: [
          'Calibrate compass and orient maps',
          'Plan route with multiple waypoints',
          'Navigate one leg at night using bearings only',
          'Recover from a 90-degree navigation error',
          'Lead a post-race map-reading workshop for others',
        ],
        materials: [
          'Compass',
          'Topographic maps',
          'Headlamp with red mode',
          'Whistle',
        ],
        tips: [
          'Practice pace-counting in a safe environment first.',
          'Red light preserves night vision during checks.',
        ],
        completed: true,
      ),
      Challenge(
        id: 'community_service',
        title: 'Community Service',
        shortDescription:
            'Plan and participate in a community improvement project.',
        imageUrl: 'https://picsum.photos/id/1005/800/400',
        hardTask:
            'Run a “Community Sprint” — mobilize 30 volunteers in 48 hours, design a measurable project (e.g., paint mural, repair playground), document impact and gather signatures.',
        subtasks: [
          'Identify community need and secure permissions',
          'Assemble volunteer roster and materials',
          'Complete the project in scheduled sprint window',
          'Measure & report impact (photos, beneficiary quotes)',
          'Create a plan for maintenance for the next 6 months',
        ],
        materials: ['Paints & brushes', 'Safety gloves', 'Permission letters'],
        tips: [
          'Local leaders increase buy-in and speed up permissions.',
          'Short bursts with clear roles increase volunteer retention.',
        ],
      ),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Update a specific challenge by id
  void _updateChallenge(Challenge updated) {
    setState(() {
      final idx = _challenges.indexWhere((c) => c.id == updated.id);
      if (idx >= 0) _challenges[idx] = updated;
    });
  }

  // Floating action button: For example, create a new post or challenge
  void _onFabPressed() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Create new post or challenge (not implemented)'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = <Widget>[
      LeadershipChallengesOverviewPage(
        challenges: _challenges,
        onOpenChallenge: (challenge) async {
          // Navigate immediately to dynamic ChallengeDetailPage and wait for result
          final result = await Navigator.push<Challenge>(
            context,
            MaterialPageRoute(
              builder: (context) => ChallengeDetailPage(
                challenge: challenge,
                onMarkCompleted: (updatedChallenge) {
                  _updateChallenge(updatedChallenge);
                },
              ),
            ),
          );

          // If a Challenge is returned, update it
          if (result != null) {
            _updateChallenge(result);
          }
        },
      ),
      const ScoutStoriesPage(),
      const SustainabilityTasksPage(),
      const SocialFeedPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Qiyadeh Hub'),
        backgroundColor: const Color(0xFF0D47A1),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notifications clicked')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Logout: Return to login screen
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D47A1), Color(0xFF1565C0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: _pages.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1565C0),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.flag), label: 'Challenges'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Stories'),
          BottomNavigationBarItem(
            icon: Icon(Icons.eco),
            label: 'Sustainability',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Social Feed',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onFabPressed,
        backgroundColor: const Color(0xFF0D47A1),
        tooltip: 'Create New',
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ----------------------- LEADERSHIP CHALLENGES OVERVIEW -----------------------

typedef OpenChallengeCallback = void Function(Challenge challenge);

class LeadershipChallengesOverviewPage extends StatelessWidget {
  final List<Challenge> challenges;
  final OpenChallengeCallback onOpenChallenge;

  const LeadershipChallengesOverviewPage({
    super.key,
    required this.challenges,
    required this.onOpenChallenge,
  });

  Widget _buildChallengeCard(BuildContext context, Challenge c) {
    return Card(
      color: c.completed
          ? Colors.green.withOpacity(0.85)
          : const Color(0xE6FFFFFF),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      elevation: 6,
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(c.imageUrl),
          radius: 26,
        ),
        title: Text(
          c.title,
          style: TextStyle(
            color: c.completed ? Colors.white : const Color(0xFF0D47A1),
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        subtitle: Text(
          c.shortDescription,
          style: TextStyle(
            color: c.completed ? Colors.white70 : Colors.black87,
          ),
        ),
        trailing: Icon(
          c.completed ? Icons.check_circle : Icons.arrow_forward_ios,
          color: c.completed ? Colors.white : const Color(0xFF0D47A1),
        ),
        onTap: () {
          // Open the dynamic detail page immediately
          onOpenChallenge(c);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: challenges.length,
      itemBuilder: (context, index) {
        final c = challenges[index];
        return _buildChallengeCard(context, c);
      },
    );
  }
}

// ----------------------- CHALLENGE DETAIL PAGE (DYNAMIC) -----------------------

class ChallengeDetailPage extends StatefulWidget {
  final Challenge challenge;
  final void Function(Challenge updatedChallenge) onMarkCompleted;

  const ChallengeDetailPage({
    super.key,
    required this.challenge,
    required this.onMarkCompleted,
  });

  @override
  State<ChallengeDetailPage> createState() => _ChallengeDetailPageState();
}

class _ChallengeDetailPageState extends State<ChallengeDetailPage> {
  late Challenge _challenge;
  late List<bool> _checked;
  late String
  _notes; // Define _notes as a String variable, used in the Notes card

  @override
  void initState() {
    super.initState();
    _challenge = widget.challenge;
    _checked = List<bool>.filled(_challenge.subtasks.length, false);
    _notes = '';
  }

  int get _completedCount => _checked.where((v) => v).length;

  double get _progress => _challenge.subtasks.isEmpty
      ? 0
      : _completedCount / _challenge.subtasks.length;

  void _toggleChecked(int idx) {
    setState(() {
      _checked[idx] = !_checked[idx];
    });
  }

  void _checkAll() {
    setState(() {
      for (int i = 0; i < _checked.length; i++) _checked[i] = true;
    });
  }

  void _uncheckAll() {
    setState(() {
      for (int i = 0; i < _checked.length; i++) _checked[i] = false;
    });
  }

  Future<void> _markAsCompleted() async {
    final allDone = _checked.every((v) => v);
    if (!allDone) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Subtasks not complete'),
            content: Text(
              'Only $_completedCount of ${_checked.length} subtasks complete.\n'
              'Are you sure you want to mark "${_challenge.title}" as completed?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Force Complete'),
              ),
            ],
          );
        },
      );

      if (!(confirmed ?? false)) {
        return; // user cancelled
      }
    }

    setState(() {
      _challenge = _challenge.copyWith(completed: true);
    });

    // Inform parent about the updated challenge
    widget.onMarkCompleted(_challenge);

    // Return the updated challenge to caller (so overview updates)
    Navigator.of(context).pop(_challenge);

    // Optionally show a snackbar (if navigation hasn't occurred yet, it's okay, but popped so safe)
    // We won't show a snackbar after pop to avoid context issues.
  }

  Widget _buildBanner() {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
      child: Image.network(
        _challenge.imageUrl,
        height: 180,
        width: double.infinity,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return SizedBox(
            height: 180,
            child: Center(
              child: CircularProgressIndicator(
                value: progress.expectedTotalBytes != null
                    ? progress.cumulativeBytesLoaded /
                          (progress.expectedTotalBytes ?? 1)
                    : null,
                color: Colors.white,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 180,
            color: Colors.grey.shade300,
            child: const Center(child: Icon(Icons.image_not_supported)),
          );
        },
      ),
    );
  }

  // (Removed unused _buildCustomCheckbox method)

  Widget _buildSubtasksList() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.checklist),
              title: Text('Subtasks (${_completedCount}/${_checked.length})'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton(
                    onPressed: _checkAll,
                    child: const Text(
                      'Check All',
                      style: TextStyle(
                        fontSize: 11,
                      ), // 30% smaller than default (16)
                    ),
                  ),
                  TextButton(
                    onPressed: _uncheckAll,
                    child: const Text(
                      'Uncheck All',
                      style: TextStyle(
                        fontSize: 11,
                      ), // 30% smaller than default (16)
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: _challenge.subtasks.length,
              separatorBuilder: (context, idx) => const Divider(height: 1),
              itemBuilder: (context, idx) {
                final sub = _challenge.subtasks[idx];
                return CheckboxListTile(
                  title: Text(sub),
                  value: _checked[idx],
                  onChanged: (val) {
                    _toggleChecked(idx);
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMaterialsAndTips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0),
      child: Column(
        children: [
          Card(
            margin: const EdgeInsets.only(top: 6, bottom: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Materials',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: _challenge.materials
                        .map(
                          (m) => Chip(
                            label: Text(m),
                            backgroundColor: Colors.grey[200],
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
          Card(
            margin: const EdgeInsets.only(top: 6, bottom: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pro Tips',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ..._challenge.tips.map(
                    (t) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.lightbulb, size: 18),
                          const SizedBox(width: 8),
                          Expanded(child: Text(t)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesCard() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Notes & Reflection',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              minLines: 3,
              maxLines: 6,
              decoration: const InputDecoration(
                hintText:
                    'Write observations, improvements, or links to photos...',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) {
                setState(() {
                  _notes = v; // Store user input in _notes
                });
              },
              controller: TextEditingController(text: _notes),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressFooter() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10),
      child: Column(
        children: [
          LinearProgressIndicator(value: _progress, minHeight: 8),
          const SizedBox(height: 8),
          Row(
            children: [
              Text('${(_progress * 100).toStringAsFixed(0)}% complete'),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: _markAsCompleted,
                icon: const Icon(Icons.check_circle_outline),
                label: Text(
                  _challenge.completed ? 'Completed' : 'Mark as Completed',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _challenge.completed
                      ? Colors.grey
                      : const Color.fromARGB(255, 22, 108, 194),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(_challenge.title),
        backgroundColor: const Color(0xFF0D47A1),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildBanner(),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0D47A1), Color(0xFF1565C0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _challenge.title,
                    style: theme.textTheme.headlineLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _challenge.shortDescription,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    margin: EdgeInsets.zero,
                    color: Colors.white.withOpacity(0.95),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Hard Task',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _challenge.hardTask,
                            style: const TextStyle(fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
            const SizedBox(height: 8),
            _buildSubtasksList(),
            _buildMaterialsAndTips(),
            _buildNotesCard(),
            _buildProgressFooter(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

// ----------------------- SCOUT STORIES -----------------------

class ScoutStoriesPage extends StatelessWidget {
  const ScoutStoriesPage({super.key});

  Widget _buildStoryCard(
    BuildContext context, {
    required String title,
    required String author,
    required String summary,
    required String imageUrl,
  }) {
    return Card(
      color: const Color(0xE6FFFFFF),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      elevation: 7,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Read story: "$title" by $author')),
          );
        },
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(16),
              ),
              child: Image.network(
                imageUrl,
                width: 130,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Color(0xFF0D47A1),
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'by $author',
                      style: const TextStyle(
                        color: Colors.black54,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      summary,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  final List<Map<String, String>> stories = const [
    {
      'title': 'Camping Adventure',
      'author': 'Ahmed',
      'summary': 'How our troop overcame a sudden storm during camp.',
      'imageUrl': 'https://picsum.photos/id/1011/200/120',
    },
    {
      'title': 'Sustainability Journey',
      'author': 'Sara',
      'summary': 'My experience leading a local recycling campaign.',
      'imageUrl': 'https://picsum.photos/id/1025/200/120',
    },
    {
      'title': 'Leadership Lessons',
      'author': 'Yousef',
      'summary': 'What I learned from guiding younger scouts.',
      'imageUrl': 'https://picsum.photos/id/1015/200/120',
    },
    {
      'title': 'Mountain Hike',
      'author': 'Mona',
      'summary': 'Tackling the toughest trails with determination.',
      'imageUrl': 'https://picsum.photos/id/1003/200/120',
    },
    {
      'title': 'Community Outreach',
      'author': 'Khaled',
      'summary': 'Organizing a neighborhood clean-up event.',
      'imageUrl': 'https://picsum.photos/id/1005/200/120',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: stories.length,
      itemBuilder: (context, index) {
        final s = stories[index];
        return _buildStoryCard(
          context,
          title: s['title']!,
          author: s['author']!,
          summary: s['summary']!,
          imageUrl: s['imageUrl']!,
        );
      },
    );
  }
}

// ----------------------- SUSTAINABILITY TASKS -----------------------

class SustainabilityTasksPage extends StatelessWidget {
  const SustainabilityTasksPage({super.key});

  Widget _buildTaskCard(
    BuildContext context, {
    required String task,
    required String details,
    required IconData icon,
    bool completed = false,
  }) {
    return Card(
      color: completed
          ? Colors.green.withOpacity(0.7)
          : Colors.white.withOpacity(0.9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      elevation: 6,
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF0D47A1), size: 42),
        title: Text(
          task,
          style: TextStyle(
            color: completed ? Colors.white : const Color(0xFF0D47A1),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Text(
          details,
          style: TextStyle(color: completed ? Colors.white70 : Colors.black87),
        ),
        trailing: Icon(
          completed ? Icons.check_circle : Icons.check_circle_outline,
          color: completed ? Colors.white : const Color(0xFF0D47A1),
        ),
        onTap: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Selected task: $task')));
        },
      ),
    );
  }

  final List<Map<String, dynamic>> tasks = const [
    {
      'task': 'Monthly Clean-Up',
      'details': 'Organize a local park clean-up this month.',
      'icon': Icons.cleaning_services,
      'completed': false,
    },
    {
      'task': 'Tree Planting',
      'details': 'Plant at least 5 trees in your community.',
      'icon': Icons.nature,
      'completed': true,
    },
    {
      'task': 'Recycle Drive',
      'details': 'Collect recyclable materials and educate others.',
      'icon': Icons.recycling,
      'completed': false,
    },
    {
      'task': 'Water Conservation',
      'details': 'Promote water-saving tips within your troop.',
      'icon': Icons.water_drop,
      'completed': false,
    },
    {
      'task': 'Energy Saving',
      'details': 'Implement energy-saving practices at home and camp.',
      'icon': Icons.bolt,
      'completed': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final t = tasks[index];
        return _buildTaskCard(
          context,
          task: t['task'],
          details: t['details'],
          icon: t['icon'],
          completed: t['completed'],
        );
      },
    );
  }
}

// ----------------------- SOCIAL FEED -----------------------

class SocialFeedPage extends StatelessWidget {
  const SocialFeedPage({super.key});

  final List<Map<String, dynamic>> posts = const [
    {
      'username': 'ScoutLeader1',
      'profilePic': 'https://i.pravatar.cc/150?img=1',
      'content':
          'Completed the Tree Planting challenge today! Feeling proud 🌳 #sustainability',
      'likes': 34,
      'comments': 5,
      'image': 'https://picsum.photos/id/102/300/200',
      'time': '2h ago',
    },
    {
      'username': 'ScoutGirl24',
      'profilePic': 'https://i.pravatar.cc/150?img=5',
      'content':
          'Can’t wait for the summer camp this year! Who else is coming? ⛺',
      'likes': 18,
      'comments': 3,
      'image': null,
      'time': '5h ago',
    },
    {
      'username': 'ScoutBrother',
      'profilePic': 'https://i.pravatar.cc/150?img=8',
      'content':
          'Had a blast at the leadership workshop today. Learned so much! #qiyadehhub',
      'likes': 45,
      'comments': 10,
      'image': 'https://picsum.photos/id/1039/300/200',
      'time': '1d ago',
    },
  ];

  Widget _buildPostCard(BuildContext context, Map<String, dynamic> post) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User info row
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(post['profilePic']),
                  radius: 22,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post['username'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(post['time'], style: const TextStyle(fontSize: 12)),
                  ],
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.more_vert),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Post options clicked')),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(post['content'], style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            if (post['image'] != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  post['image'],
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 180,
                ),
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.thumb_up, color: Colors.blue.shade700),
                const SizedBox(width: 4),
                Text('${post['likes']}'),
                const SizedBox(width: 24),
                Icon(Icons.comment, color: Colors.blue.shade700),
                const SizedBox(width: 4),
                Text('${post['comments']}'),
                const Spacer(),
                TextButton.icon(
                  icon: const Icon(Icons.thumb_up_alt_outlined),
                  label: const Text('Like'),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Liked post by ${post['username']}'),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        return _buildPostCard(context, posts[index]);
      },
    );
  }
}
