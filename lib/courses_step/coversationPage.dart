import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:lingua/courses_step/testWord.dart' as next;

class ChatMessage {
  final String text;
  final bool isBot; // left = female , right = male
  final String avatarPath;

  ChatMessage({
    required this.text,
    required this.isBot,
    required this.avatarPath,
  });
}

class SpeakingLearnPage extends StatefulWidget {
  const SpeakingLearnPage({super.key});

  @override
  State<SpeakingLearnPage> createState() => _SpeakingLearnPageState();
}

class _SpeakingLearnPageState extends State<SpeakingLearnPage> {
  final FlutterTts flutterTts = FlutterTts();

  bool isPlaying = false;
  bool isPaused = false;
  bool _isMuted = false;

  double progress = 0.0;
  double playbackSpeed = 1.0;
  final List<double> availableSpeeds = [0.5, 1.0, 1.5, 2.0];

  int currentMessageIndex = 0;
  int currentCharIndex = 0;
  int _spokenFrom = 0;

  String visibleText = "";

  List<int> messageStartPositions = [];

  final List<ChatMessage> messages = [
    ChatMessage(
      text: "Hi Alex, It's raining a lot today.",
      isBot: true,
      avatarPath: 'assets/SVG/Ava2.png',
    ),
    ChatMessage(
      text: "Yes, and the wind is getting stronger.",
      isBot: false,
      avatarPath: 'assets/SVG/Ava1.png',
    ),
    ChatMessage(
      text: "I know, I'm wearing my jacket because it's so cold",
      isBot: true,
      avatarPath: 'assets/SVG/Ava2.png',
    ),
    ChatMessage(
      text: "Same here! I'm drinking hot coffee right now.",
      isBot: false,
      avatarPath: 'assets/SVG/Ava1.png',
    ),
    ChatMessage(
      text: "Good idea!",
      isBot: true,
      avatarPath: 'assets/SVG/Ava2.png',
    ),
  ];

  String get fullConversation => messages.map((e) => e.text).join(" ");
  int get totalLength => fullConversation.length;

  @override
  void initState() {
    super.initState();
    _calculateMessageStartPositions();
    initTts();
  }

  void _calculateMessageStartPositions() {
    messageStartPositions.clear();
    int pos = 0;
    for (int i = 0; i < messages.length; i++) {
      messageStartPositions.add(pos);
      pos += messages[i].text.length;
      if (i < messages.length - 1) {
        pos += 1;
      }
    }
  }

  int _getCurrentMessageIndex(int charIndex) {
    for (int i = 0; i < messageStartPositions.length; i++) {
      if (i == messageStartPositions.length - 1 ||
          charIndex < messageStartPositions[i + 1]) {
        return i;
      }
    }
    return messages.length - 1;
  }

  Future<void> _setVoice(bool isFemale) async {
    await flutterTts.setPitch(isFemale ? 1.2 : 0.7);

    var voices = await flutterTts.getVoices;
    if (voices is List) {
      List<Map<String, String>> enVoices = [];

      for (var voice in voices) {
        if (voice is Map) {
          final v = Map<String, String>.from(
            voice.map((k, v) => MapEntry(k.toString(), v.toString())),
          );
          if (v['locale'] != null && v['locale']!.startsWith('en')) {
            enVoices.add(v);
          }
        }
      }

      List<String> femaleKeywords = [
        'female',
        'samantha',
        'karen',
        'victoria',
        'moira',
        'tessa',
      ];
      List<String> maleKeywords = [
        'male',
        'alex',
        'aaron',
        'arthur',
        'daniel',
        'fred',
        'bruce',
      ];

      Map<String, String>? selectedVoice;

      for (var v in enVoices) {
        final name = (v['name'] ?? '').toLowerCase();

        if (isFemale && femaleKeywords.any((kw) => name.contains(kw))) {
          selectedVoice = v;
          break;
        } else if (!isFemale && maleKeywords.any((kw) => name.contains(kw))) {
          selectedVoice = v;
          break;
        }
      }

      if (selectedVoice != null) {
        await flutterTts.setVoice(selectedVoice);
      }
    }
  }

  Future<void> _setVoiceForMessage(int index) async {
    bool isFemale = messages[index].isBot;
    await _setVoice(isFemale);
  }

  void initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setVolume(1.0);

    flutterTts.setStartHandler(() {
      if (mounted) {
        setState(() {
          isPlaying = true;
          isPaused = false;
        });
      }
    });

    flutterTts.setProgressHandler((text, start, end, word) {
      if (!mounted) return;

      int absoluteEnd = (_spokenFrom + end).clamp(0, totalLength);

      setState(() {
        progress = absoluteEnd / totalLength;
        currentCharIndex = absoluteEnd;
        visibleText = fullConversation.substring(0, absoluteEnd);
      });
    });

    flutterTts.setCompletionHandler(() {
      if (!mounted) return;

      int start = messageStartPositions[currentMessageIndex];
      int endOfMsg = start + messages[currentMessageIndex].text.length;
      currentCharIndex = endOfMsg;

      if (currentMessageIndex < messages.length - 1) {
        currentCharIndex += 1;
      }

      setState(() {
        progress = currentCharIndex / totalLength;
        visibleText = fullConversation.substring(0, currentCharIndex);
      });

      currentMessageIndex++;

      if (currentMessageIndex < messages.length) {
        _speakNextMessage();
      } else {
        setState(() {
          isPlaying = false;
          isPaused = false;
          progress = 1.0;
          visibleText = fullConversation;
        });

        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (sheetContext) {
                return _buildSuccessSheet(sheetContext);
              },
            );
          }
        });
      }
    });
  }

  Future<void> _speakNextMessage() async {
    if (currentMessageIndex >= messages.length || currentMessageIndex < 0) {
      if (mounted) {
        setState(() {
          isPlaying = false;
          isPaused = false;
          progress = 1.0;
          visibleText = fullConversation;
        });
      }
      return;
    }

    await flutterTts.stop();
    await Future.delayed(const Duration(milliseconds: 400));

    await _setVoiceForMessage(currentMessageIndex);

    await Future.delayed(const Duration(milliseconds: 250));

    final msg = messages[currentMessageIndex];
    final msgStart = messageStartPositions[currentMessageIndex];
    String textToSpeak = msg.text;

    if (currentCharIndex > msgStart) {
      int offset = currentCharIndex - msgStart;
      if (offset < msg.text.length) {
        textToSpeak = msg.text.substring(offset);
      } else {
        currentMessageIndex++;
        _speakNextMessage();
        return;
      }
    }

    _spokenFrom = currentCharIndex;
    await flutterTts.speak(textToSpeak);
  }

  Future<void> _play() async {
    if (currentCharIndex >= totalLength) {
      currentCharIndex = 0;
      progress = 0.0;
      visibleText = "";
      currentMessageIndex = 0;
    }

    await _speakNextMessage();
  }

  Future<void> _pause() async {
    await flutterTts.pause();
    setState(() {
      isPlaying = false;
      isPaused = true;
    });
  }

  Future<void> _seekTo(double value) async {
    int newIndex = (totalLength * value).round().clamp(0, totalLength);

    await flutterTts.stop();

    setState(() {
      progress = value;
      currentCharIndex = newIndex;
      visibleText = fullConversation.substring(0, newIndex);
      isPlaying = false;
      isPaused = false;
      currentMessageIndex = _getCurrentMessageIndex(newIndex);
    });

    await _play();
  }

  void _toggleSpeed() async {
    int currentIndex = availableSpeeds.indexOf(playbackSpeed);
    int nextIndex = (currentIndex + 1) % availableSpeeds.length;
    double newSpeed = availableSpeeds[nextIndex];

    await flutterTts.setSpeechRate(newSpeed * 0.4);

    setState(() {
      playbackSpeed = newSpeed;
    });
  }

  Future<void> _toggleMute() async {
    setState(() => _isMuted = !_isMuted);
    await flutterTts.setVolume(_isMuted ? 0.0 : 1.0);
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FA),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildFab(),
      bottomNavigationBar: _buildTtsPlayer(),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Container(
                padding: const EdgeInsets.only(left: 16, right: 16),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.07,
                color: AppColors.neutral0,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: AppColors.neutral200,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          color: AppColors.neutral400,
                          size: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Stack(
                        children: [
                          Positioned(
                            top: MediaQuery.of(context).size.height * 0.028,
                            left: MediaQuery.of(context).size.width * 0.003,
                            right: MediaQuery.of(context).size.width * 0.05,
                            child: SizedBox(
                              height: 16,
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  const progress = 0.25;
                                  final fillWidth =
                                      constraints.maxWidth * progress;
                                  return Stack(
                                    children: [
                                      Container(
                                        width: constraints.maxWidth,
                                        height: double.infinity,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFFBE4D5),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: fillWidth,
                                        height: double.infinity,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          gradient: const LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors: [
                                              AppColors.warning500,
                                              AppColors.secondary500,
                                            ],
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          child: Stack(
                                            children: [
                                              Positioned(
                                                top: 3,
                                                left: 16,
                                                right: 9,
                                                height: 3,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.white
                                                        .withOpacity(0.3),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              Positioned(
                                                top: 4,
                                                left: 2,
                                                child: Transform.rotate(
                                                  angle: -0.5,
                                                  child: Container(
                                                    width: 7,
                                                    height: 4,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                        0xFFFFCCAA,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Positioned(
                                                top: 10,
                                                left: 3.5,
                                                child: Container(
                                                  width: 3,
                                                  height: 3,
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: Color(
                                                          0xFFFFCCAA,
                                                        ),
                                                        shape: BoxShape.circle,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              height: 200,
              margin: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: const DecorationImage(
                  image: AssetImage('assets/images/speak.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.fromLTRB(
                  20,
                  10,
                  20,
                  MediaQuery.of(context).padding.bottom + 150,
                ),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  return _buildChatBubble(messages[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatBubble(ChatMessage msg) {
    String messageText = msg.text;

    int startIndex = fullConversation.indexOf(messageText);
    int endIndex = startIndex + messageText.length;

    String shownText = "";

    if (currentCharIndex >= endIndex) {
      shownText = messageText;
    } else if (currentCharIndex > startIndex) {
      shownText = messageText.substring(0, currentCharIndex - startIndex);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: msg.isBot
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        children: [
          if (msg.isBot) _buildAvatar(msg.avatarPath),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: msg.isBot
                    ? const Color.fromARGB(255, 105, 255, 163)
                    : const Color.fromARGB(255, 176, 133, 255),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(shownText, style: const TextStyle(fontSize: 15)),
            ),
          ),
          const SizedBox(width: 8),
          if (!msg.isBot) _buildAvatar(msg.avatarPath),
        ],
      ),
    );
  }

  Widget _buildAvatar(String path) {
    return CircleAvatar(
      radius: 18,
      backgroundColor: Colors.transparent,
      child: Image.asset(path),
    );
  }

  Widget _buildTtsPlayer() {
    return BottomAppBar(
      height: 85,
      color: Colors.white,
      elevation: 8,
      shape: const CircularNotchedRectangle(),
      notchMargin: 6,
      child: SafeArea(
        top: false,
        child: Container(
          height: 74,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 28,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      icon: Icon(
                        _isMuted ? Icons.volume_off : Icons.volume_up,
                        color: Colors.grey[700],
                        size: 22,
                      ),
                      onPressed: _toggleMute,
                    ),
                    GestureDetector(
                      onTap: _toggleSpeed,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.orange, width: 1.5),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          "${playbackSpeed}x",
                          style: const TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              SizedBox(
                height: 26,
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 3,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 6,
                    ),
                  ),
                  child: Slider(
                    value: progress,
                    min: 0,
                    max: 1,
                    activeColor: Colors.orange,
                    inactiveColor: Colors.orange.withOpacity(0.25),
                    onChanged: _seekTo,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessSheet(BuildContext sheetContext) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 60, 24, 30),
          decoration: const BoxDecoration(
            color: Color(0xFFE8F9F1),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Excellent!",
                style: TextStyle(
                  color: Color(0xFF46AF7B),
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "You've finished this lesson!",
                style: TextStyle(
                  color: Color(0xFF46AF7B),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 25),
              GestureDetector(
                onTap: () => _continueAndNavigate(sheetContext),
                child: Image.asset(
                  'assets/images/Buttonontinue.png',
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox(),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: -40,
          left: 24,
          child: Image.asset(
            'assets/images/avatar.png',
            width: 80,
            height: 80,
            errorBuilder: (context, error, stackTrace) =>
                const CircleAvatar(radius: 40, child: Icon(Icons.face)),
          ),
        ),
      ],
    );
  }

  void _continueAndNavigate(BuildContext sheetContext) async {
    await flutterTts.stop();

    // ignore: use_build_context_synchronously
    Navigator.pop(sheetContext);

    await Future.delayed(const Duration(milliseconds: 250));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (BuildContext context) => const next.SpeakingLearnPage(),
      ),
    );
  }

  Widget _buildFab() {
    return FloatingActionButton(
      backgroundColor: Colors.white,
      elevation: 6,
      shape: const CircleBorder(),
      onPressed: () {
        if (isPlaying) {
          _pause();
        } else {
          _play();
        }
      },
      child: Icon(
        isPlaying ? Icons.pause : Icons.play_arrow,
        color: Colors.green,
        size: 32,
      ),
    );
  }
}
