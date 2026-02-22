import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:lingua/constants/app_colors.dart';

class ChatMessage {
  final String text;
  final bool isBot;
  final String avatarPath;

  ChatMessage({
    required this.text,
    required this.isBot,
    required this.avatarPath,
  });
}

class SpeakingLearnPage extends StatefulWidget {
  const SpeakingLearnPage({Key? key}) : super(key: key);

  @override
  State<SpeakingLearnPage> createState() => _SpeakingLearnPageState();
}

class _SpeakingLearnPageState extends State<SpeakingLearnPage> {
  final FlutterTts flutterTts = FlutterTts();
  final ScrollController _scrollController = ScrollController();

  bool isPlaying = false;
  double progress = 0.0;
  double playbackSpeed = 1.0;
  bool _isMuted = false;
  int currentMessageIndex = 0;
  final List<double> availableSpeeds = [0.5, 1.0, 1.5, 2.0];

  final List<ChatMessage> messages = [
    ChatMessage(
      text: "Hi Alex, It's raining a lot today.",
      isBot: true,
      avatarPath: 'assets/images/Ava2.png',
    ),
    ChatMessage(
      text: "Yes, and the wind is getting stronger.",
      isBot: false,
      avatarPath: 'assets/images/Ava1.png',
    ),
    ChatMessage(
      text: "I know, I'm wearing my jacket because it's so cold",
      isBot: true,
      avatarPath: 'assets/images/Ava2.png',
    ),
    ChatMessage(
      text: "Same here! I'm drinking hot coffee right now.",
      isBot: false,
      avatarPath: 'assets/images/Ava1.png',
    ),
    ChatMessage(
      text: "Good idea!",
      isBot: true,
      avatarPath: 'assets/images/Ava2.png',
    ),
  ];

  @override
  void initState() {
    super.initState();
    initTts();
  }

  void initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);

    flutterTts.setStartHandler(() {
      setState(() => isPlaying = true);
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        if (currentMessageIndex < messages.length - 1) {
          currentMessageIndex++;
          _updateProgress();
          _speak();
          _scrollToCurrentMessage();
        } else {
          isPlaying = false;
          progress = 1.0;
        }
      });
    });
  }

  void _updateProgress() {
    setState(() {
      progress = currentMessageIndex / (messages.length - 1);
    });
  }

  Future<void> _speak() async {
    await flutterTts.speak(messages[currentMessageIndex].text);
  }

  void _playPause() {
    if (isPlaying) {
      flutterTts.stop();
      setState(() => isPlaying = false);
    } else {
      if (progress >= 1.0) {
        currentMessageIndex = 0;
        progress = 0.0;
      }
      _speak();
    }
  }

  void _toggleSpeed() async {
    int currentIndex = availableSpeeds.indexOf(playbackSpeed);
    int nextIndex = (currentIndex + 1) % availableSpeeds.length;
    playbackSpeed = availableSpeeds[nextIndex];
    await flutterTts.setSpeechRate(playbackSpeed * 0.4);
    setState(() {});
  }

  void _toggleMute() async {
    setState(() => _isMuted = !_isMuted);
    await flutterTts.setVolume(_isMuted ? 0.0 : 1.0);
  }

  void _scrollToCurrentMessage() {
    _scrollController.animateTo(
      currentMessageIndex * 70.0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FA),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              color: Colors.white,
              child: Row(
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
                                  top:
                                      MediaQuery.of(context).size.height *
                                      0.028,
                                  left:
                                      MediaQuery.of(context).size.width * 0.003,
                                  right:
                                      MediaQuery.of(context).size.width * 0.05,
                                  child: SizedBox(
                                    height: 16,
                                    child: LayoutBuilder(
                                      builder: (context, constraints) {
                                        const progress = 0.65;
                                        final fillWidth =
                                            constraints.maxWidth * progress;
                                        return Stack(
                                          children: [
                                            Container(
                                              width: constraints.maxWidth,
                                              height: double.infinity,
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFFBE4D5),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                            ),
                                            Container(
                                              width: fillWidth,
                                              height: double.infinity,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(20),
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
                                                borderRadius:
                                                    BorderRadius.circular(20),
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
                                                              shape: BoxShape
                                                                  .circle,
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

                  const SizedBox(width: 16),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        double headerProgress =
                            currentMessageIndex / (messages.length - 1);

                        return Stack(
                          children: [
                            Container(
                              height: 16,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFBE4D5),
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              height: 16,
                              width: constraints.maxWidth * headerProgress,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: const LinearGradient(
                                  colors: [Colors.orange, Colors.deepOrange],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "A Rainy Afternoon",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset(
                  'assets/images/speak.png',
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  return _buildChatBubble(messages[index]);
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildFab(),
      bottomNavigationBar: _buildTtsPlayer(),
    );
  }

  Widget _buildChatBubble(ChatMessage msg) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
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
                    ? const Color(0xFFE2F9EB)
                    : const Color(0xFFE8DDFD),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(msg.text, style: const TextStyle(fontSize: 15)),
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
      color: Colors.white,
      elevation: 8,
      shape: const CircularNotchedRectangle(),
      notchMargin: 6,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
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
                        vertical: 2,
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
              SizedBox(
                height: 24,
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 3,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 6,
                    ),
                    overlayShape: const RoundSliderOverlayShape(
                      overlayRadius: 12,
                    ),
                  ),
                  child: Slider(
                    value: progress,
                    activeColor: Colors.orange,
                    inactiveColor: Colors.orange.withOpacity(0.25),
                    onChanged: (v) {
                      setState(() {
                        progress = v;
                        currentMessageIndex = (v * (messages.length - 1))
                            .round();
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFab() {
    return FloatingActionButton(
      backgroundColor: Colors.white,
      elevation: 6,
      shape: const CircleBorder(),
      onPressed: _playPause,
      child: Icon(
        isPlaying ? Icons.pause : Icons.play_arrow,
        color: Colors.green,
        size: 32,
      ),
    );
  }
}
