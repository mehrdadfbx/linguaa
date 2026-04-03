import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:lingua/courses_step/coversationPage.dart';
// import 'package:lingua/constants/app_colors.dart'; // در صورت نیاز از کامنت خارج کنید

class LessontwoScreen extends StatefulWidget {
  const LessontwoScreen({super.key});

  @override
  State<LessontwoScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessontwoScreen> {
  final FlutterTts flutterTts = FlutterTts();

  // متن دقیقاً مطابق با فاصله‌گذاری‌ها و خطوط درون عکس تنظیم شده است
  final String lessonText =
      "The volcano is erupting with great force,\n"
      " sending smoke and ash into the dark sky.\n"
      " Lava is moving down the mountain, burning trees and houses\n"
      "nearby. Hot air is rising around the volcano, and\n"
      "the sky is turning red. Fire is spreading on the\n"
      " ground, and everything is shining in the dark.";

  int get totalLength => lessonText.length;

  bool isPlaying = false;
  bool isPaused = false;
  bool _isMuted = false;
  double progress = 0.0;
  int currentCharIndex = 0;
  double playbackSpeed = 1.0;
  final List<double> availableSpeeds = [0.5, 1.0, 1.5, 2.0];
  bool _isManualStop = false;

  List<String> words = [];
  List<int> wordStartIndices = [];
  int currentWordIndex = 0;
  int _spokenFrom = 0;

  final ScrollController _scrollController = ScrollController();

  bool _hasShownSuccess = false; // ← اضافه شد برای جلوگیری از نمایش چندباره

  @override
  void initState() {
    super.initState();
    _hasShownSuccess = false;
    _splitIntoWords();
    initTts();
  }

  void _continueAndNavigate(BuildContext sheetContext) async {
    await flutterTts.stop();
    // Navigator.pop(sheetContext);

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (BuildContext context) => SpeakingLearnPage()),
    );
  }

  void _showSuccessBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return _buildSuccessSheet(sheetContext);
      },
    );
  }

  void _splitIntoWords() {
    words.clear();
    wordStartIndices.clear();
    final regex = RegExp(r"\b[\w']+\b");
    for (final match in regex.allMatches(lessonText)) {
      words.add(match.group(0)!);
      wordStartIndices.add(match.start);
    }
  }

  int _findCurrentWordIndex(int position) {
    if (position <= 0 || wordStartIndices.isEmpty) return 0;
    for (int i = wordStartIndices.length - 1; i >= 0; i--) {
      if (wordStartIndices[i] <= position) {
        return i;
      }
    }
    return 0;
  }

  void initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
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

    flutterTts.setCompletionHandler(() {
      if (!_isManualStop && mounted && !_hasShownSuccess) {
        _hasShownSuccess = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;

          setState(() {
            isPlaying = false;
            isPaused = false;
            progress = 1.0;
            currentCharIndex = totalLength;
            currentWordIndex = words.isNotEmpty ? words.length - 1 : 0;
          });

          _scrollToCurrentWord();

          Future.delayed(const Duration(milliseconds: 200), () {
            if (mounted) {
              _showSuccessBottomSheet();
            }
          });
        });
      }
    });

    flutterTts.setProgressHandler((text, start, end, word) {
      if (mounted) {
        int absoluteEnd = (_spokenFrom + end).clamp(0, totalLength);
        setState(() {
          progress = absoluteEnd / totalLength;
          currentCharIndex = absoluteEnd;
          currentWordIndex = _findCurrentWordIndex(absoluteEnd);
        });
        _scrollToCurrentWord();

        // ← فیکس اصلی: وقتی به آخر متن رسید BottomSheet نمایش داده شود
        if (absoluteEnd >= totalLength - 5 && !_hasShownSuccess) {
          _hasShownSuccess = true;
          Future.delayed(const Duration(milliseconds: 300), () {
            if (mounted) {
              _showSuccessBottomSheet();
            }
          });
        }
      }
    });

    flutterTts.setErrorHandler((msg) {
      if (!_isManualStop && mounted) {
        setState(() {
          isPlaying = false;
          isPaused = false;
        });
      }
    });
  }

  void _scrollToCurrentWord() {
    if (_scrollController.hasClients &&
        currentWordIndex < wordStartIndices.length) {
      double position =
          (wordStartIndices[currentWordIndex] / totalLength) *
          _scrollController.position.maxScrollExtent;
      _scrollController.animateTo(
        position,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    flutterTts.stop();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _play() async {
    if (currentCharIndex >= totalLength) {
      currentCharIndex = 0;
      progress = 0.0;
      currentWordIndex = 0;
      _hasShownSuccess = false; // ← ریست شد
    }

    _spokenFrom = currentCharIndex;

    setState(() {
      isPlaying = true;
      isPaused = false;
    });

    String textToSpeak = lessonText.substring(currentCharIndex);
    await flutterTts.speak(textToSpeak);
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
    bool wasPlaying = isPlaying || isPaused;
    if (isPlaying || isPaused) {
      _isManualStop = true;
      await flutterTts.stop();
      await Future.delayed(const Duration(milliseconds: 50));
      _isManualStop = false;
    }
    setState(() {
      progress = value;
      currentCharIndex = newIndex;
      currentWordIndex = _findCurrentWordIndex(newIndex);
      isPlaying = false;
      isPaused = false;
      _hasShownSuccess = false; // ← ریست شد
    });
    _scrollToCurrentWord();
    if (wasPlaying) {
      await Future.delayed(const Duration(milliseconds: 100));
      await _play();
    }
  }

  void _toggleSpeed() async {
    int currentIndex = availableSpeeds.indexOf(playbackSpeed);
    int nextIndex = (currentIndex + 1) % availableSpeeds.length;
    double newSpeed = availableSpeeds[nextIndex];
    double ttsRate = newSpeed * 0.4;
    await flutterTts.setSpeechRate(ttsRate);
    setState(() {
      playbackSpeed = newSpeed;
    });
  }

  Future<void> _toggleMute() async {
    setState(() {
      _isMuted = !_isMuted;
    });
    await flutterTts.setVolume(_isMuted ? 0.0 : 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xFFF7F9FA),
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back, color: Colors.black87),
        ),
        title: const Text(
          'The Volcano is erupting',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [],
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: EdgeInsets.fromLTRB(
                  20,
                  0,
                  20,
                  MediaQuery.of(context).padding.bottom + 150,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    _buildHeaderCard(),
                    const SizedBox(height: 50),
                    _buildTextContent(),
                    const SizedBox(height: 20),
                  ],
                ),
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

  Widget _buildHeaderCard() {
    return Stack(
      alignment: Alignment.bottomCenter,
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            image: const DecorationImage(
              image: AssetImage('assets/images/StracktuerPage.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: -25,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: const [
                BoxShadow(color: Colors.black12, blurRadius: 10),
              ],
            ),
            child: const Text(
              'Structure : "to be" + verb + "ing"',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                fontFamily: 'Nunito',
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextContent() {
    return _buildHighlightedText();
  }

  Widget _buildHighlightedText() {
    if (words.isEmpty) {
      return const Text("Loading text...");
    }

    List<TextSpan> spans = [];
    int lastEnd = 0;

    // تابع کمکی برای تشخیص رنگ بر اساس خط فعلی
    Color getTextColor(int index, {bool isCurrent = false}) {
      if (isCurrent) return Colors.green; // رنگ هایلایت هنگام خواندن

      int searchIndex = index;
      if (searchIndex < lessonText.length && lessonText[searchIndex] == '\n') {
        if (searchIndex > 0) searchIndex--;
      }

      int lineStartFinal = lessonText.lastIndexOf('\n', searchIndex);
      lineStartFinal = lineStartFinal == -1 ? 0 : lineStartFinal + 1;

      int lineEndFinal = lessonText.indexOf('\n', searchIndex);
      if (lineEndFinal == -1) lineEndFinal = lessonText.length;

      String currentLine = lessonText.substring(lineStartFinal, lineEndFinal);

      // اگر خط با کلمه Example شروع شود، رنگ آن نارنجی خواهد بود
      if (currentLine.trim().startsWith("Example")) {
        return const Color(0xFFFF9800);
      }
      return const Color(0xFF2C3E50); // رنگ متن معمولی
    }

    for (int i = 0; i < words.length; i++) {
      int start = wordStartIndices[i];

      if (start > lastEnd) {
        spans.add(
          TextSpan(
            text: lessonText.substring(lastEnd, start),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: getTextColor(lastEnd),
              height: 1,
              fontFamily: 'Nunito',
            ),
          ),
        );
      }

      bool isCurrent = (i == currentWordIndex);
      spans.add(
        TextSpan(
          text: words[i],
          style: TextStyle(
            fontSize: 16,
            color: getTextColor(start, isCurrent: isCurrent),
            fontWeight: isCurrent ? FontWeight.bold : FontWeight.w500,
            height: 1.5,
            fontFamily: 'Nunito',
          ),
        ),
      );

      lastEnd = start + words[i].length;
    }

    if (lastEnd < lessonText.length) {
      spans.add(
        TextSpan(
          text: lessonText.substring(lastEnd),
          style: TextStyle(
            fontSize: 16,
            color: getTextColor(lastEnd),
            height: 1.5,
            fontFamily: 'Nunito',
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: RichText(
        textAlign: TextAlign.left,
        text: TextSpan(children: spans),
      ),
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
            mainAxisSize: MainAxisSize.min,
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
}
