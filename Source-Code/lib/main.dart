import 'package:flutter/material.dart';

void main() {
  runApp(const CyberlyApp());
}

class CyberlyApp extends StatelessWidget {
  const CyberlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cyberly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D47A1)),
        useMaterial3: true,
      ),
      home: const CyberlyHomePage(),
    );
  }
}

class _DashboardItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _DashboardItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}

class CyberlyHomePage extends StatelessWidget {
  const CyberlyHomePage({super.key});

  static const List<_DashboardItem> _items = [
    _DashboardItem(
      title: 'Learning',
      subtitle: 'Cybersecurity fundamentals & safety',
      icon: Icons.menu_book_rounded,
      color: Color(0xFF1565C0),
    ),
    _DashboardItem(
      title: 'Phishing',
      subtitle: 'Spot suspicious emails & fake sites',
      icon: Icons.phishing_rounded,
      color: Color(0xFFD84315),
    ),
    _DashboardItem(
      title: 'Password Security',
      subtitle: 'Strong passwords & MFA protection',
      icon: Icons.lock_rounded,
      color: Color(0xFF2E7D32),
    ),
    _DashboardItem(
      title: 'Malware',
      subtitle: 'Viruses, ransomware & prevention',
      icon: Icons.bug_report_rounded,
      color: Color(0xFFC62828),
    ),
    _DashboardItem(
      title: 'Network Security',
      subtitle: 'Wi-Fi, firewalls & VPN basics',
      icon: Icons.wifi_lock_rounded,
      color: Color(0xFF00838F),
    ),
    _DashboardItem(
      title: 'Quiz',
      subtitle: 'Test your cybersecurity knowledge',
      icon: Icons.quiz_rounded,
      color: Color(0xFF6A1B9A),
    ),
  ];

  void _openPage(BuildContext context, _DashboardItem item) {
    Widget page;
    switch (item.title) {
      case 'Learning':
        page = LearningPage(color: item.color);
        break;
      case 'Phishing':
        page = TopicDetailPage(
          title: 'Phishing',
          color: item.color,
          icon: item.icon,
          explanation:
              'Phishing is a cyberattack where scammers pretend to be a trusted person or organization—such as a bank, university, or delivery service—to trick you into revealing passwords, financial details, or personal information.',
          warningSigns: const [
            'Mismatched or look-alike sender email addresses (e.g., support@bank-verify-99.com).',
            'Artificial urgency or threats like "Your account will be suspended in 2 hours!"',
            'Generic greetings ("Dear Customer") instead of your actual name.',
            'Unexpected attachments or shortened links hiding the real destination.',
          ],
          safetyTips: const [
            'Always inspect the sender\'s full email address before clicking any link.',
            'Hover over links (or long-press on mobile) to preview the real URL.',
            'Visit banking, shopping, or university portals directly via bookmarks or official apps.',
            'Never share one-time verification codes (OTP/MFA) with anyone.',
          ],
        );
        break;
      case 'Password Security':
        page = TopicDetailPage(
          title: 'Password Security',
          color: item.color,
          icon: item.icon,
          explanation:
              'Strong, unique passwords paired with Multi-Factor Authentication (MFA) are your primary defense against account takeovers. Reusing the same password across sites means a single data breach can compromise all your accounts.',
          warningSigns: const [
            'Using short passwords or common patterns like "Password123" or birthdays.',
            'Reusing the same password across email, banking, and social media.',
            'Saving passwords in plain-text notes, spreadsheets, or sticky notes.',
            'Receiving unexpected password-reset or login-alert emails.',
          ],
          safetyTips: const [
            'Use long passphrases (e.g., 4+ random words with numbers and symbols).',
            'Follow the golden rule: one account = one unique password.',
            'Use a reputable password manager to generate and store passwords safely.',
            'Enable Multi-Factor Authentication (authenticator app preferred over SMS).',
          ],
        );
        break;
      case 'Malware':
        page = TopicDetailPage(
          title: 'Malware',
          color: item.color,
          icon: item.icon,
          explanation:
              'Malware (malicious software) includes viruses, worms, ransomware, spyware, and Trojans designed to damage devices, steal personal data, or lock your files for ransom.',
          warningSigns: const [
            'Sudden device slowdowns, overheating, or frequent crashes.',
            'Unexpected pop-ups, browser redirects, or fake "device infected" warnings.',
            'Unfamiliar apps or browser extensions you never installed.',
            'Files suddenly locked or renamed with strange extensions.',
          ],
          safetyTips: const [
            'Download apps only from official app stores or verified developer websites.',
            'Avoid pirated software, cracked games, and unknown email attachments.',
            'Keep your operating system, browser, and apps updated to patch security flaws.',
            'Back up important files regularly to a cloud drive or external storage.',
          ],
        );
        break;
      case 'Network Security':
        page = TopicDetailPage(
          title: 'Network Security',
          color: item.color,
          icon: item.icon,
          explanation:
              'Network security protects your data as it travels between your device and the internet. Unsecured public Wi-Fi and misconfigured home routers can expose your traffic to attackers on the same network.',
          warningSigns: const [
            'Connecting to open public Wi-Fi networks without a password.',
            'Browser warnings about invalid or untrusted HTTPS certificates.',
            'Leaving your home router\'s default admin password unchanged.',
            'Devices automatically joining unknown Wi-Fi hotspots.',
          ],
          safetyTips: const [
            'Use mobile data (4G/5G) or a trusted VPN when accessing sensitive accounts on public Wi-Fi.',
            'Keep your device\'s built-in firewall turned ON.',
            'Secure home Wi-Fi with WPA2 or WPA3 encryption and a strong password.',
            'Turn off "Auto-Join" for open Wi-Fi networks on your phone and laptop.',
          ],
        );
        break;
      case 'Quiz':
      default:
        page = QuizPage(color: item.color);
        break;
    }

    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cyberly',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Cybersecurity Awareness Dashboard',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'Choose a topic below to start learning.',
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                itemCount: _items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.05,
                ),
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => _openPage(context, item),
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 26,
                              backgroundColor: item.color.withOpacity(0.12),
                              child: Icon(item.icon, size: 28, color: item.color),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              item.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.subtitle,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LearningTopic {
  final String title;
  final String summary;
  final String details;
  final IconData icon;

  const _LearningTopic({
    required this.title,
    required this.summary,
    required this.details,
    required this.icon,
  });
}

class LearningPage extends StatelessWidget {
  final Color color;

  const LearningPage({super.key, required this.color});

  static const List<_LearningTopic> _topics = [
    _LearningTopic(
      title: '1. Understanding Cyber Threats',
      summary: 'Learn what cyber threats are and how attackers target everyday users.',
      details:
          'A cyber threat is any attempt to steal data, damage devices, or trick users online. Common threats include phishing emails, malicious downloads (malware), and social engineering.\n\nMost attacks rely on human error—like clicking an urgent link or reusing a weak password—rather than advanced hacking.',
      icon: Icons.warning_amber_rounded,
    ),
    _LearningTopic(
      title: '2. Information Security Basics',
      summary: 'Confidentiality, Integrity, and Availability explained simply.',
      details:
          'Information security rests on three core principles:\n• Confidentiality: Keeping private data accessible only to authorized people.\n• Integrity: Ensuring data stays accurate and unaltered.\n• Availability: Making sure your files and accounts are accessible when you need them (for example, through regular backups).',
      icon: Icons.security_rounded,
    ),
    _LearningTopic(
      title: '3. Digital Privacy & Social Media',
      summary: 'Protect your personal details and manage app permissions.',
      details:
          'Personal details like your birthday, phone number, location, and student ID can be used for identity theft or targeted scams.\n\nReview social media privacy settings, limit who can see your posts, and check phone app permissions so apps only access what they truly need.',
      icon: Icons.privacy_tip_rounded,
    ),
    _LearningTopic(
      title: '4. Safe Internet & Browsing Habits',
      summary: 'Verify websites, avoid risky downloads, and stay safe on public Wi-Fi.',
      details:
          'Always check for HTTPS and verify the exact domain name before entering a password. Avoid logging into banking or sensitive accounts on open public Wi-Fi, and only install apps from official app stores.',
      icon: Icons.public_rounded,
    ),
    _LearningTopic(
      title: '5. Everyday Protection Checklist',
      summary: 'Simple daily habits that prevent most common cyber incidents.',
      details:
          '• Use strong, unique passwords for every account.\n• Turn on Multi-Factor Authentication (MFA).\n• Keep your OS, browser, and apps updated.\n• Back up important files regularly.\n• Pause and verify before clicking urgent links.',
      icon: Icons.checklist_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Learning'),
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _topics.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final topic = _topics[index];
          return Card(
            elevation: 1.5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              leading: CircleAvatar(
                backgroundColor: color.withOpacity(0.12),
                child: Icon(topic.icon, color: color),
              ),
              title: Text(
                topic.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(topic.summary),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => _LearningDetailPage(topic: topic, color: color),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _LearningDetailPage extends StatelessWidget {
  final _LearningTopic topic;
  final Color color;

  const _LearningDetailPage({required this.topic, required this.color});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(topic.title),
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: color.withOpacity(0.12),
                  child: Icon(topic.icon, color: color, size: 28),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    topic.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              topic.details,
              style: const TextStyle(fontSize: 15, height: 1.55),
            ),
          ],
        ),
      ),
    );
  }
}

class TopicDetailPage extends StatelessWidget {
  final String title;
  final Color color;
  final IconData icon;
  final String explanation;
  final List<String> warningSigns;
  final List<String> safetyTips;

  const TopicDetailPage({
    super.key,
    required this.title,
    required this.color,
    required this.icon,
    required this.explanation,
    required this.warningSigns,
    required this.safetyTips,
  });

  Widget _buildSection(String heading, List<String> items, IconData bulletIcon) {
    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              heading,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 10),
            ...items.map(
              (text) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(bulletIcon, size: 18, color: color),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        text,
                        style: const TextStyle(fontSize: 14, height: 1.4),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 1.5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(icon, color: color, size: 26),
                        const SizedBox(width: 8),
                        Text(
                          'What is $title?',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: color,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      explanation,
                      style: const TextStyle(fontSize: 14.5, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            _buildSection('Warning Signs', warningSigns, Icons.warning_rounded),
            const SizedBox(height: 12),
            _buildSection('Safety Tips', safetyTips, Icons.check_circle_rounded),
          ],
        ),
      ),
    );
  }
}

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;

  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

class QuizPage extends StatefulWidget {
  final Color color;

  const QuizPage({super.key, required this.color});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  static const List<_QuizQuestion> _questions = [
    _QuizQuestion(
      question:
          'You receive an urgent email claiming your university account will be deleted in 2 hours unless you click a link. What should you do?',
      options: [
        'Click the link and log in immediately',
        'Reply asking if the email is real',
        'Ignore the link and visit the official university portal directly',
        'Forward the email to your classmates',
      ],
      correctIndex: 2,
    ),
    _QuizQuestion(
      question: 'Which of the following is the strongest password habit?',
      options: [
        'Using your birthday with an exclamation mark',
        'Using one complex password for every website',
        'Using a unique passphrase for each account',
        'Saving passwords in a plain-text note',
      ],
      correctIndex: 2,
    ),
    _QuizQuestion(
      question: 'What does Multi-Factor Authentication (MFA) do?',
      options: [
        'Speeds up your internet connection',
        'Requires a second proof of identity beyond your password',
        'Replaces the need for software updates',
        'Blocks all pop-up ads',
      ],
      correctIndex: 1,
    ),
    _QuizQuestion(
      question:
          'Which type of malware disguises itself as useful or free software to trick you into installing it?',
      options: ['Trojan', 'Firewall', 'VPN', 'Authenticator'],
      correctIndex: 0,
    ),
    _QuizQuestion(
      question:
          'What is the best way to protect your files from ransomware?',
      options: [
        'Turn off your firewall',
        'Back up important files regularly to cloud or external storage',
        'Use open public Wi-Fi',
        'Disable automatic updates',
      ],
      correctIndex: 1,
    ),
    _QuizQuestion(
      question:
          'You are at a café on open public Wi-Fi and need to check your bank account. What is safest?',
      options: [
        'Log in normally on the open Wi-Fi',
        'Switch to mobile data (4G/5G) or use a trusted VPN',
        'Turn off your device firewall',
        'Share the Wi-Fi network with others',
      ],
      correctIndex: 1,
    ),
    _QuizQuestion(
      question: 'What does a padlock icon (HTTPS) on a website guarantee?',
      options: [
        'The website is 100% legitimate and safe',
        'The connection between your browser and the site is encrypted',
        'The site cannot contain phishing',
        'Your password cannot be guessed',
      ],
      correctIndex: 1,
    ),
    _QuizQuestion(
      question:
          'A friend texts you: "I accidentally sent my 6-digit verification code to your phone, can you send it to me?" What should you do?',
      options: [
        'Send the code right away',
        'Never share one-time verification codes with anyone',
        'Post the code on social media',
        'Disable your account password',
      ],
      correctIndex: 1,
    ),
    _QuizQuestion(
      question: 'Why is keeping your phone and laptop updated important?',
      options: [
        'Updates patch known security vulnerabilities',
        'Updates delete your old photos',
        'Updates turn off your Wi-Fi',
        'Updates replace your password manager',
      ],
      correctIndex: 0,
    ),
    _QuizQuestion(
      question: 'Which Wi-Fi security standard should you use at home?',
      options: [
        'Open (no password)',
        'WEP',
        'WPA2 or WPA3',
        'Default router password',
      ],
      correctIndex: 2,
    ),
  ];

  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  void _nextQuestion() {
    if (_selectedOption == null) return;
    if (_selectedOption == _questions[_currentIndex].correctIndex) {
      _score++;
    }
    if (_currentIndex + 1 < _questions.length) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      setState(() {
        _finished = true;
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) {
      final percentage = ((_score / _questions.length) * 100).round();
      final passed = percentage >= 70;
      return Scaffold(
        appBar: AppBar(
          title: const Text('Quiz Result'),
          backgroundColor: widget.color,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  passed ? Icons.emoji_events_rounded : Icons.refresh_rounded,
                  size: 72,
                  color: passed ? Colors.amber[700] : widget.color,
                ),
                const SizedBox(height: 16),
                Text(
                  'Your Score: $_score / ${_questions.length} ($percentage%)',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  passed
                      ? 'Great job! You have a solid grasp of cybersecurity basics.'
                      : 'Keep practicing! Review the learning modules and try again.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: _restartQuiz,
                  icon: const Icon(Icons.replay_rounded),
                  label: const Text('Retake Quiz'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.color,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final q = _questions[_currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: Text('Quiz (${_currentIndex + 1}/${_questions.length})'),
        backgroundColor: widget.color,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(
              value: (_currentIndex + 1) / _questions.length,
              color: widget.color,
              backgroundColor: widget.color.withOpacity(0.15),
            ),
            const SizedBox(height: 20),
            Text(
              q.question,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: q.options.length,
                itemBuilder: (context, idx) {
                  final selected = _selectedOption == idx;
                  return Card(
                    elevation: selected ? 2 : 0.5,
                    color: selected ? widget.color.withOpacity(0.1) : null,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(
                        color: selected ? widget.color : Colors.grey.shade300,
                      ),
                    ),
                    child: RadioListTile<int>(
                      value: idx,
                      groupValue: _selectedOption,
                      activeColor: widget.color,
                      title: Text(q.options[idx]),
                      onChanged: (val) {
                        setState(() {
                          _selectedOption = val;
                        });
                      },
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: _selectedOption == null ? null : _nextQuestion,
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.color,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(
                _currentIndex + 1 == _questions.length
                    ? 'Finish Quiz'
                    : 'Next Question',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
