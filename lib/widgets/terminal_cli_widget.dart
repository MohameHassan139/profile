import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/portfolio_colors.dart';
import '../theme/portfolio_theme.dart';

class TerminalLine {
  final String text;
  final bool isInput;

  TerminalLine(this.text, {this.isInput = false});
}

class TerminalCliWidget extends StatefulWidget {
  const TerminalCliWidget({super.key});

  @override
  State<TerminalCliWidget> createState() => _TerminalCliWidgetState();
}

class _TerminalCliWidgetState extends State<TerminalCliWidget> {
  final List<TerminalLine> _lines = [];
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();

  bool _isWritingCommand = false;

  @override
  void initState() {
    super.initState();
    _lines.add(TerminalLine('===================================================='));
    _lines.add(TerminalLine('      MOHAMED HASSAN - ICPC COMPETITIVE SHELL       '));
    _lines.add(TerminalLine('===================================================='));
    _lines.add(TerminalLine('Welcome! Type "help" to see list of available commands.'));
    _lines.add(TerminalLine(''));
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleInput(String input) {
    final cleanInput = input.trim();
    if (cleanInput.isEmpty) return;

    setState(() {
      _lines.add(TerminalLine('mohamed@icpc_community:~\$ $cleanInput', isInput: true));
    });
    
    _inputController.clear();
    
    if (_isWritingCommand) return;
    _parseCommand(cleanInput.toLowerCase());
  }

  Future<void> _parseCommand(String cmd) async {
    _scrollToBottom();
    
    if (cmd == 'help') {
      _lines.add(TerminalLine('Available Commands:'));
      _lines.add(TerminalLine('  about                  - Display professional developer bio'));
      _lines.add(TerminalLine('  skills                 - Print detailed tech stack database'));
      _lines.add(TerminalLine('  projects               - Display published & open-source projects'));
      _lines.add(TerminalLine('  solve_contest_problem  - Simulate solving an ICPC geometry contest problem'));
      _lines.add(TerminalLine('  clear                  - Clear terminal buffer'));
    } else if (cmd == 'about') {
      _lines.add(TerminalLine('--- PROFESSIONAL SUMMARY ---'));
      _lines.add(TerminalLine('Results-driven Flutter Developer with 2+ years of experience.'));
      _lines.add(TerminalLine('Expert in Clean Architecture, MVVM/BLoC, Firebase, and RESTful APIs.'));
      _lines.add(TerminalLine('Proven problem solver from training for the International Collegiate'));
      _lines.add(TerminalLine('Programming Contest (ICPC), solving 200+ contest problems in teams.'));
    } else if (cmd == 'skills') {
      _lines.add(TerminalLine('--- TECHNICAL STACK DATABASE ---'));
      _lines.add(TerminalLine('  Mobile:      Flutter | Dart | Kotlin | Responsive UI'));
      _lines.add(TerminalLine('  Architect:   Bloc/Cubit | GetX | Provider | Clean Architecture | MVVM'));
      _lines.add(TerminalLine('  Backend:     REST APIs | Firebase | SQLite | Dio / HTTP'));
      _lines.add(TerminalLine('  Practices:   SOLID | Design Patterns | Clean Code | Unit Testing | CI/CD'));
      _lines.add(TerminalLine('  Algorithms:  Graph Theory | Dynamic Programming | C++ | Python'));
    } else if (cmd == 'projects') {
      _lines.add(TerminalLine('--- ACTIVE PROJECTS INDEX ---'));
      _lines.add(TerminalLine('  - Saboba: Buy/Sell Marketplace (Google Play & App Store, 1k+ installs)'));
      _lines.add(TerminalLine('  - AR Furniture Shopping: 3D Visualization + Augmented Reality'));
      _lines.add(TerminalLine('  - Al-Quran Al-Karim: Lightweight Quran App (Audio playback + indices)'));
      _lines.add(TerminalLine('  - Bookly: Book Discovery with Clean Architecture (MVVM + Cubit + GetIt)'));
    } else if (cmd == 'clear') {
      setState(() {
        _lines.clear();
      });
    } else if (cmd == 'solve_contest_problem') {
      await _runSimulation();
    } else {
      _lines.add(TerminalLine('bash: command not found: $cmd. Type "help" for a list of commands.'));
    }
    
    setState(() {});
    _scrollToBottom();
  }

  Future<void> _runSimulation() async {
    setState(() {
      _isWritingCommand = true;
    });

    final steps = [
      'Initializing contest workspace context...',
      'Problem loaded: "Computational geometry obstacle sweep-line shortest path"',
      'Complexity limit: Time Limit 1.0s / Memory Limit 256MB',
      'Step 1: Constructing dynamic Segment Tree array structure...',
      '[OK] Segment Tree initialized with O(N log N) space complexity.',
      'Step 2: Processing sweepline coordinate sweep from x=0 to x=10^6...',
      '[COMPUTING] Checking 200+ polygon constraints...',
      '[COMPUTING] Recurrence formulation: DP[i] = min(DP[j] + dist(j, i)) + sweep_offset',
      'Step 3: Optimizing path search via Dijkstra algorithm with min-priority-heap...',
      '[HEAP MATCH] Shortest path discovered: Path Cost = 413.2514',
      'Verifying solution against 50 systemic test cases...',
      'Test Cases 1-10:   PASSED [0.002s]',
      'Test Cases 11-30:  PASSED [0.012s]',
      'Test Cases 31-50:  PASSED [0.024s]',
      '=======================================',
      'STATUS: SUCCESS [AC - Accepted]',
      'Score: 100/100 points',
      'Memory Utilized: 4.8 MB',
      'Execution Time:  0.038s',
      '=======================================',
    ];

    for (final step in steps) {
      await Future.delayed(const Duration(milliseconds: 200));
      if (!mounted) return;
      setState(() {
        _lines.add(TerminalLine(step));
      });
      _scrollToBottom();
    }

    setState(() {
      _isWritingCommand = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF060913),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: PortfolioColors.neonCyan.withOpacity(0.25),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: PortfolioColors.neonMint.withOpacity(0.04),
            blurRadius: 20,
            spreadRadius: 2,
          )
        ],
      ),
      child: Column(
        children: [
          // Terminal Title Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF0B0F1C),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
              border: Border(
                bottom: BorderSide(
                  color: PortfolioColors.neonCyan.withOpacity(0.15),
                ),
              ),
            ),
            child: Row(
              children: [
                // Window controls decoration
                Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF5F56),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFBD2E),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Color(0xFF27C93F),
                    shape: BoxShape.circle,
                  ),
                ),
                const Spacer(),
                Text(
                  'mohamed@icpc_community: ~',
                  style: PortfolioTheme.terminalStyle.copyWith(
                    color: PortfolioColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                const Spacer(),
                const SizedBox(width: 60), // Balanced spacers
              ],
            ),
          ),
          
          // Terminal Screen Content
          Expanded(
            child: InkWell(
              onTap: () {
                if (!_focusNode.hasFocus) {
                  _focusNode.requestFocus();
                }
              },
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              hoverColor: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount: _lines.length + 1,
                  itemBuilder: (context, index) {
                    // Render current input line as last item
                    if (index == _lines.length) {
                      return Row(
                        children: [
                          Text(
                            'mohamed@icpc_community:~\$ ',
                            style: PortfolioTheme.terminalStyle,
                          ),
                          Expanded(
                            child: TextField(
                              controller: _inputController,
                              focusNode: _focusNode,
                              cursorColor: PortfolioColors.neonMint,
                              cursorWidth: 8,
                              cursorHeight: 16,
                              style: PortfolioTheme.terminalStyle,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                              onSubmitted: _handleInput,
                              readOnly: _isWritingCommand,
                            ),
                          ),
                        ],
                      );
                    }

                    final line = _lines[index];
                    Color textColor = PortfolioColors.neonMint;
                    if (line.isInput) {
                      textColor = Colors.white;
                    } else if (line.text.contains('[COMPUTING]')) {
                      textColor = PortfolioColors.neonAmber;
                    } else if (line.text.contains('[OK]') || line.text.contains('SUCCESS')) {
                      textColor = Colors.greenAccent;
                    } else if (line.text.startsWith('bash:')) {
                      textColor = PortfolioColors.neonPink;
                    } else if (line.text.startsWith('==')) {
                      textColor = PortfolioColors.neonIndigo.withOpacity(0.6);
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        line.text,
                        style: PortfolioTheme.terminalStyle.copyWith(
                          color: textColor,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
