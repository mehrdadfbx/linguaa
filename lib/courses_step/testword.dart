import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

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

  bool isAnimating = false;
  String? flyingWord;
  Offset? startOffset;
  Offset? targetOffset;

  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    for (var word in options) {
      sourceKeys[word] = GlobalKey();
    }

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _shakeAnimation = Tween<double>(begin: 0, end: 1).animate(_shakeController)
      ..addListener(() {
        setState(() {});
      });

    _initTts();
  }

  Future<void> _initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.4);
    Future.delayed(const Duration(milliseconds: 500), () {
      _speakSentence();
    });
  }

  Future<void> _speakSentence() async {
    String textToRead = "$sentenceStart ${selectedWord ?? ''}";
    await flutterTts.speak(textToRead);
  }

  @override
  void dispose() {
    flutterTts.stop();
    _shakeController.dispose();
    super.dispose();
  }

  void _onWordSelected(String word) {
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

    setState(() {
      startOffset = sourceBox.localToGlobal(Offset.zero);
      targetOffset = targetBox.localToGlobal(Offset.zero);
      flyingWord = word;
      isAnimating = true;
      selectedWord = null;
    });

    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        setState(() {
          isAnimating = false;
          selectedWord = word;
          flyingWord = null;
        });
        _shakeController.forward(from: 0.0);
      }
    });
  }

  void _checkAnswer() {
    if (selectedWord == null) return;

    if (selectedWord == correctAnswer) {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (context) => _buildSuccessSheet(() {
          Navigator.pop(context);
        }),
      );
    } else {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (context) => _buildErrorSheet(() {
          Navigator.pop(context);
          setState(() {
            selectedWord = null;
          });
        }),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double shakeOffset = sin(_shakeAnimation.value * pi * 4) * 8;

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
                      Transform.translate(
                        offset: Offset(
                          selectedWord != null ? shakeOffset : 0,
                          0,
                        ),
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

                /// CHECK BUTTON (IMAGE ONLY)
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

            if (isAnimating && startOffset != null && targetOffset != null)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOutCubic,
                top: targetOffset!.dy,
                left: targetOffset!.dx,
                child: _buildWordChip(flyingWord!, isSelected: true),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildWordChip(String text, {required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFFF8A26) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: isSelected
            ? const [BoxShadow(color: Color(0xFFE6761A), offset: Offset(0, 4))]
            : [BoxShadow(color: Color(0x22000000), offset: Offset(0, 3))],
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
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.shade200,
            ),
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.grey),
              iconSize: 20,
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const SizedBox(width: 15),
          const Expanded(
            child: LinearProgressIndicator(
              value: 0.4,
              minHeight: 10,
              backgroundColor: Color(0xFFFBE4D5),
              valueColor: AlwaysStoppedAnimation(Colors.orange),
            ),
          ),
        ],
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
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 30),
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
          GestureDetector(onTap: onAction, child: Image.asset(buttonImage)),
        ],
      ),
    );
  }
}
