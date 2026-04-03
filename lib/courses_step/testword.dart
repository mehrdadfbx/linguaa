import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:lingua/courses_step/ListeningPage.dart';
// import 'package:lingua/courses_step/SentenceBuilderPage.dart'; // added missing import

class SpeakingLearnPage extends StatefulWidget {
  const SpeakingLearnPage({Key? key}) : super(key: key);

  @override
  State<SpeakingLearnPage> createState() => _SpeakingLearnPageState();
}

class _SpeakingLearnPageState extends State<SpeakingLearnPage>
    with TickerProviderStateMixin {
  final String sentenceStart = "The wind is getting";
  final List<String> options = ['sweet', 'snowing', 'see', 'tiny'];
  final String correctAnswer = 'snowing';
  String? selectedWord;

  FlutterTts flutterTts = FlutterTts();

  GlobalKey targetKey = GlobalKey();
  Map<String, GlobalKey> sourceKeys = {};
  bool isCorrect = false;
  bool isWrong = false;
  bool isAnimating = false;
  String? flyingWord;
  Offset? flyOffset;

  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;
  Timer? _initTimer; // for managing the initial delayed TTS

  @override
  void initState() {
    super.initState();
    for (var word in options) {
      sourceKeys[word] = GlobalKey();
    }

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _shakeAnimation = CurvedAnimation(
      parent: _shakeController,
      curve: Curves.easeInOut,
    );

    _initTts();
  }

  Future<void> _initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    _initTimer = Timer(const Duration(milliseconds: 500), () {
      if (mounted) {
        _speakSentence();
      }
    });
  }

  Future<void> _speakSentence() async {
    if (!mounted) return;
    String textToRead = "$sentenceStart ${selectedWord ?? ''}";
    await flutterTts.speak(textToRead);
  }

  @override
  void dispose() {
    _initTimer?.cancel();
    flutterTts.stop();
    _shakeController.dispose();
    super.dispose();
  }

  void _onWordSelected(String word) {
    setState(() {
      isCorrect = false;
      isWrong = false;
    });

    if (isAnimating) return;

    if (selectedWord == word) {
      setState(() {
        selectedWord = null;
      });
      return;
    }

    final RenderBox sourceBox =
        sourceKeys[word]!.currentContext!.findRenderObject() as RenderBox;
    final RenderBox targetBox =
        targetKey.currentContext!.findRenderObject() as RenderBox;

    final RenderBox? stackBox = context.findRenderObject() as RenderBox?;
    if (stackBox == null) return;

    final Offset localStart = stackBox.globalToLocal(
      sourceBox.localToGlobal(Offset.zero),
    );
    final Offset localTarget = stackBox.globalToLocal(
      targetBox.localToGlobal(Offset.zero),
    );

    setState(() {
      flyOffset = localStart;
      flyingWord = word;
      isAnimating = true;
      selectedWord = null;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          flyOffset = localTarget;
        });
      }
    });

    // after the animation completes, set the selected word and clean up
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        setState(() {
          selectedWord = word;
          flyingWord = null;
          isAnimating = false;
        });
      }
    });
  }

  void _playSuccessFeedback() {
    flutterTts.speak("Great job!");
  }

  void _playErrorFeedback() {
    flutterTts.speak("Try again");
    _shakeController.forward(from: 0);
  }

  void _checkAnswer() {
    if (selectedWord == null) return;

    if (selectedWord == correctAnswer) {
      setState(() {
        isCorrect = true;
        isWrong = false;
      });

      _playSuccessFeedback();

      Future.delayed(const Duration(milliseconds: 300), () {
        if (!mounted) return;

        showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
          builder: (context) => _buildSuccessSheet(() {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SentenceBuilderPage()),
            );
          }),
        );
      });
    } else {
      setState(() {
        isWrong = true;
        isCorrect = false;
      });

      _playErrorFeedback();

      Future.delayed(const Duration(milliseconds: 500), () {
        if (!mounted) return;

        showModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
          builder: (context) => _buildErrorSheet(() {
            Navigator.pop(context);
            setState(() {
              selectedWord = null;
              isWrong = false;
            });
          }),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F9),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _buildHeader(context),
                const SizedBox(height: 30),
                const Text(
                  "Listen to the audio and put the words in order.",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),

                /// Character + Audio
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/Happy.png',
                      width: 100,
                      height: 100,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.pets, size: 80, color: Colors.green),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: _speakSentence,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: const Icon(
                          Icons.volume_up,
                          size: 30,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                /// Sentence Box
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade200,
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Text(
                        sentenceStart,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 10),

                      AnimatedBuilder(
                        animation: _shakeAnimation,
                        builder: (context, child) {
                          final double angle = selectedWord != null
                              ? sin(_shakeAnimation.value * pi * 5) * 0.15
                              : 0.0;
                          return Transform.rotate(angle: angle, child: child);
                        },
                        child: GestureDetector(
                          onTap: selectedWord != null
                              ? () {
                                  setState(() {
                                    selectedWord = null;
                                  });
                                }
                              : null,
                          child: Container(
                            key: targetKey,
                            alignment: Alignment.center,
                            child: selectedWord != null
                                ? _buildWordChip(
                                    selectedWord!,
                                    isSelected: true,
                                    isCorrect: isCorrect,
                                    isWrong: isWrong,
                                  )
                                : Container(
                                    width: 100,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: Colors.grey.shade400,
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                          ),
                        ),
                      ),
                      const Text(" ."),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                /// Options
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Wrap(
                    spacing: 15,
                    runSpacing: 15,
                    alignment: WrapAlignment.center,
                    children: options.map((word) {
                      bool isHidden =
                          (selectedWord == word) || (flyingWord == word);
                      return Opacity(
                        opacity: isHidden ? 0.0 : 1.0,
                        child: GestureDetector(
                          key: sourceKeys[word],
                          onTap: isHidden ? null : () => _onWordSelected(word),
                          child: _buildWordChip(word, isSelected: false),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const Spacer(),

                /// CHECK BUTTON
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: GestureDetector(
                    onTap: selectedWord != null ? _checkAnswer : null,
                    child: Image.asset(
                      selectedWord != null
                          ? 'assets/images/btn_check_active.png'
                          : 'assets/images/btn_check_inactive.png',
                      height: 55,
                      width: double.infinity,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),

            if (isAnimating && flyOffset != null && flyingWord != null)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOutCubic,
                top: flyOffset!.dy,
                left: flyOffset!.dx,
                child: RepaintBoundary(
                  child: _buildWordChip(flyingWord!, isSelected: true),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildWordChip(
    String text, {
    required bool isSelected,
    bool isCorrect = false,
    bool isWrong = false,
  }) {
    Color bgColor = Colors.white;

    if (isSelected) {
      if (isCorrect) {
        bgColor = Colors.green;
      } else if (isWrong) {
        bgColor = Colors.red;
      } else {
        bgColor = const Color(0xFFFF8A26);
      }
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: isCorrect
                ? Colors.green.withOpacity(0.4)
                : isWrong
                ? Colors.red.withOpacity(0.4)
                : const Color(0x22000000),
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: isSelected ? Colors.white : Colors.black87,
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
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
                          final fillWidth = constraints.maxWidth * progress;
                          return Stack(
                            children: [
                              Container(
                                width: constraints.maxWidth,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFBE4D5),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              Container(
                                width: fillWidth,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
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
                                  borderRadius: BorderRadius.circular(20),
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        top: 3,
                                        left: 16,
                                        right: 9,
                                        height: 3,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(
                                              0.3,
                                            ),
                                            borderRadius: BorderRadius.circular(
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
                                              color: const Color(0xFFFFCCAA),
                                              borderRadius:
                                                  BorderRadius.circular(10),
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
                                          decoration: const BoxDecoration(
                                            color: Color(0xFFFFCCAA),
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
    );
  }

  Widget _buildSuccessSheet(VoidCallback onAction) {
    return _buildSheetBase(
      title: "Perfect!",
      message: "Your pronunciation is correct.",
      textColor: const Color(0xFF46AF7B),
      bgColor: const Color(0xFFE8F9F1),
      buttonImage: 'assets/images/Buttonontinue.png',
      onAction: onAction,
    );
  }

  Widget _buildErrorSheet(VoidCallback onAction) {
    return _buildSheetBase(
      title: "Almost!",
      message: "Please try again.",
      textColor: const Color(0xFFEE544A),
      bgColor: const Color(0xFFFFF0F0),
      buttonImage: 'assets/images/ButtonontinueRed.png',
      onAction: onAction,
    );
  }

  Widget _buildSheetBase({
    required String title,
    required String message,
    required Color textColor,
    required Color bgColor,
    required String buttonImage,
    required VoidCallback onAction,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 60, 24, 30),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: textColor,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 25),
              GestureDetector(
                onTap: onAction,
                child: Image.asset(
                  buttonImage,
                  errorBuilder: (context, error, stackTrace) =>
                      const Row(mainAxisAlignment: MainAxisAlignment.center),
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
}
