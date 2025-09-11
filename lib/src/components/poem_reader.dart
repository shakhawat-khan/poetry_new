import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

class PoemAudioReaderPage extends StatefulWidget {
  final String title;
  final String author;
  final List<String> lines;

  const PoemAudioReaderPage({
    super.key,
    required this.title,
    required this.author,
    required this.lines,
  });

  @override
  State<PoemAudioReaderPage> createState() => _PoemAudioReaderPageState();
}

class _PoemAudioReaderPageState extends State<PoemAudioReaderPage> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentLine = -1;
  bool _isPlaying = false;
  bool _isPaused = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _flutterTts.setStartHandler(() => setState(() => _isPlaying = true));
    _flutterTts.setCompletionHandler(() {
      setState(() => _isPlaying = false);
      _nextLine();
    });
    _flutterTts.setPauseHandler(() => setState(() => _isPaused = true));
    _flutterTts.setContinueHandler(() => setState(() => _isPaused = false));
    _flutterTts.setErrorHandler((msg) {
      setState(() {
        _isPlaying = false;
        _isPaused = false;
      });
    });
  }

  void _speakLine(int index) async {
    if (index < 0 || index >= widget.lines.length) return;

    setState(() => _currentLine = index);

    // ❌ Removed auto scroll

    await _flutterTts.speak(widget.lines[index]);
  }

  void _nextLine() {
    if (_currentLine + 1 < widget.lines.length) {
      _speakLine(_currentLine + 1);
    } else {
      setState(() {
        _currentLine = -1;
        _isPlaying = false;
      });
    }
  }

  void _startReading() {
    if (!_isPlaying) {
      _speakLine(
          _currentLine + 1 >= widget.lines.length ? 0 : _currentLine + 1);
      setState(() {
        _isPaused = false;
      });
    }
  }

  void _pauseReading() async {
    await _flutterTts.pause();
    setState(() => _isPaused = true);
  }

  void _resumeReading() async {
    if (_currentLine >= 0 && _currentLine < widget.lines.length) {
      await _flutterTts.speak(widget.lines[_currentLine]);
      setState(() => _isPaused = false);
    }
  }

  void _stopReading() {
    _flutterTts.stop();
    setState(() {
      _currentLine = -1;
      _isPlaying = false;
      _isPaused = false;
    });
  }

  void _copyAllText() {
    final String fullText =
        "${widget.title}\nby ${widget.author}\n\n${widget.lines.join('\n')}";
    Clipboard.setData(ClipboardData(text: fullText));
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Poem copied!")));
  }

  @override
  void dispose() {
    _flutterTts.stop();
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildCircleButton(
      {required IconData icon, required VoidCallback onTap, Color? color}) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 30,
        backgroundColor: color ?? Colors.blue,
        child: Icon(icon, size: 28, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.copy),
            tooltip: "Copy All",
            onPressed: _copyAllText,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Title
            Text(
              widget.title,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            // Author
            Text(
              "by ${widget.author}",
              style: TextStyle(
                fontSize: 18,
                fontStyle: FontStyle.italic,
                color: Colors.grey[700],
              ),
              textAlign: TextAlign.center,
            ),
            const Divider(height: 30, thickness: 1),

            // Poem lines with Scrollbar
            Expanded(
              child: RawScrollbar(
                controller: _scrollController,
                thumbVisibility: true,
                radius: const Radius.circular(12),
                thickness: 8,
                thumbColor: Colors.blue.shade400,
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: SelectableText.rich(
                    TextSpan(
                      children: widget.lines.asMap().entries.map((entry) {
                        final index = entry.key;
                        final line = entry.value;

                        return TextSpan(
                          text: '$line\n',
                          style: TextStyle(
                            fontSize: 18,
                            height: 1.6,
                            fontFamily: "serif",
                            fontWeight: _currentLine == index
                                ? FontWeight.bold
                                : FontWeight.normal,
                            backgroundColor: _currentLine == index
                                ? Colors.yellow[200]
                                : Colors.transparent,
                          ),
                        );
                      }).toList(),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

            // Audio Control Buttons
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildCircleButton(
                    icon: _isPlaying && !_isPaused
                        ? Icons.pause
                        : Icons.play_arrow,
                    onTap: () {
                      if (_isPlaying && !_isPaused) {
                        _pauseReading();
                      } else if (_isPaused) {
                        _resumeReading(); // ✅ now manually resumes
                      } else {
                        _startReading();
                      }
                    },
                    color: Colors.green,
                  ),
                  _buildCircleButton(
                    icon: Icons.stop,
                    onTap: _stopReading,
                    color: Colors.red,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
