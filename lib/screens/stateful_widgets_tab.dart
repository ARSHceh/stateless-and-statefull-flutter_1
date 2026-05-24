import 'package:flutter/material.dart';

/// A premium, highly interactive tab showcasing advanced Stateful Widgets.
class StatefulWidgetsTab extends StatefulWidget {
  final int activeThemeIndex;
  final Function(int) onThemeChange;

  const StatefulWidgetsTab({
    super.key,
    required this.activeThemeIndex,
    required this.onThemeChange,
  });

  @override
  State<StatefulWidgetsTab> createState() => _StatefulWidgetsTabState();
}

class _StatefulWidgetsTabState extends State<StatefulWidgetsTab> {
  // Local state for the Interactive Counter
  int _counter = 0;

  // Local state for the Shape Customizer
  double _shapeRadius = 16.0;
  double _shapeSize = 120.0;
  Color _shapeColor = const Color(0xFF00E5FF);

  // Local state for the Mini Tasks Board
  final TextEditingController _taskController = TextEditingController();
  final List<Map<String, dynamic>> _taskList = [
    {'title': 'Explore Stateless Widgets', 'completed': true},
    {'title': 'Interact with Counter state', 'completed': false},
    {'title': 'Customize shape radius & size', 'completed': false},
  ];

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  void _addTask() {
    if (_taskController.text.trim().isNotEmpty) {
      setState(() {
        _taskList.add({
          'title': _taskController.text.trim(),
          'completed': false,
        });
        _taskController.clear();
      });
    }
  }

  void _toggleTask(int index) {
    setState(() {
      _taskList[index]['completed'] = !_taskList[index]['completed'];
    });
  }

  void _deleteTask(int index) {
    setState(() {
      _taskList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Determine counter colors based on value
    List<Color> counterGradient;
    String counterStatus;
    if (_counter > 0) {
      counterGradient = [const Color(0xFF00C9FF), const Color(0xFF92FE9D)];
      counterStatus = 'Positive State 📈';
    } else if (_counter < 0) {
      counterGradient = [const Color(0xFFF857A6), const Color(0xFFFF5858)];
      counterStatus = 'Negative State 📉';
    } else {
      counterGradient = [const Color(0xFF4B6CB7), const Color(0xFF182848)];
      counterStatus = 'Neutral State ⚓';
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Theme Switcher Card (State moves UP to root)
          Text(
            '1. Root State: Theme Playground',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'This component changes the global theme by passing the state change up to the root widget.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 12),
          _buildThemeSelector(context),
          const SizedBox(height: 32),

          // Interactive Counter (State stays local inside this StatefulWidget)
          Text(
            '2. Local State: Reactive Counter',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'The visual display container automatically reacts to changes in state values by modifying its scale, graphics, and labels.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 16),
          _buildReactiveCounter(counterGradient, counterStatus, theme),
          const SizedBox(height: 32),

          // Shape Canvas Controller (Local state updates properties in real-time)
          Text(
            '3. Property State: Shape Canvas',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Move sliders and select colors to modify the canvas state variables in real time.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 16),
          _buildShapeCanvas(theme),
          const SizedBox(height: 32),

          // Mini Tasks list (List state updates dynamically)
          Text(
            '4. List State: Mini Tasks Board',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add, complete, and delete items from a dynamic array. Notice how Flutter animates list state changes.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 16),
          _buildTasksBoard(theme),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // BUILD THEME SELECTOR WIDGET
  Widget _buildThemeSelector(BuildContext context) {
    final cardColor = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1E2230)
        : const Color(0xFFF1F5F9);

    final List<Map<String, dynamic>> themesData = [
      {
        'name': 'Cyber Neon',
        'desc': 'Electric Glows',
        'colors': [const Color(0xFFFF007F), const Color(0xFF00E5FF)],
      },
      {
        'name': 'Royal Gold',
        'desc': 'Sleek luxury',
        'colors': [const Color(0xFFFFD700), const Color(0xFF1E2230)],
      },
      {
        'name': 'Emerald Forest',
        'desc': 'Minty fresh',
        'colors': [const Color(0xFF2ECC71), const Color(0xFF00FFCC)],
      },
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(themesData.length, (index) {
              final isSelected = widget.activeThemeIndex == index;
              final colors = themesData[index]['colors'] as List<Color>;

              return Expanded(
                child: GestureDetector(
                  onTap: () => widget.onThemeChange(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? colors[0].withValues(alpha: 0.12)
                          : Colors.black.withValues(alpha: 0.04),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? colors[0] : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colors[0],
                              ),
                            ),
                            const SizedBox(width: 4),
                            Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colors[1],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          themesData[index]['name'],
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          themesData[index]['desc'],
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey.shade500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  // BUILD REACTIVE COUNTER
  Widget _buildReactiveCounter(
    List<Color> gradient,
    String status,
    ThemeData theme,
  ) {
    final buttonStyle = ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.brightness == Brightness.dark
            ? const Color(0xFF1E2230)
            : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          // Dynamic Display Container
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutBack,
            width: 130,
            height: 130,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: gradient[0].withValues(alpha: 0.4),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              '$_counter',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Dynamic Status Pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: _decrementCounter,
                icon: const Icon(Icons.remove_circle_outline),
                iconSize: 36,
                color: Colors.redAccent,
              ),
              ElevatedButton.icon(
                onPressed: _resetCounter,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
                style: buttonStyle,
              ),
              IconButton(
                onPressed: _incrementCounter,
                icon: const Icon(Icons.add_circle_outline),
                iconSize: 36,
                color: Colors.greenAccent,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // BUILD SHAPE CANVAS
  Widget _buildShapeCanvas(ThemeData theme) {
    final cardColor = theme.brightness == Brightness.dark
        ? const Color(0xFF1E2230)
        : const Color(0xFFF1F5F9);

    final colorsOptions = [
      const Color(0xFF00E5FF),
      const Color(0xFFFF007F),
      const Color(0xFFFFD700),
      const Color(0xFF2ECC71),
      const Color(0xFF9B59B6),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          // Live Shape Canvas Display
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: theme.brightness == Brightness.dark
                  ? const Color(0xFF0F121C)
                  : const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: _shapeSize,
              height: _shapeSize,
              decoration: BoxDecoration(
                color: _shapeColor,
                borderRadius: BorderRadius.circular(_shapeRadius),
                boxShadow: [
                  BoxShadow(
                    color: _shapeColor.withValues(alpha: 0.3),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Radius Control
          Row(
            children: [
              const Icon(Icons.rounded_corner, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Slider(
                  value: _shapeRadius,
                  min: 0,
                  max: 100,
                  activeColor: _shapeColor,
                  onChanged: (val) {
                    setState(() {
                      _shapeRadius = val;
                    });
                  },
                ),
              ),
              Text(
                '${_shapeRadius.round()} px',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          // Size Control
          Row(
            children: [
              const Icon(Icons.aspect_ratio, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Slider(
                  value: _shapeSize,
                  min: 80,
                  max: 180,
                  activeColor: _shapeColor,
                  onChanged: (val) {
                    setState(() {
                      _shapeSize = val;
                    });
                  },
                ),
              ),
              Text(
                '${_shapeSize.round()} px',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Color Selector Row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: colorsOptions.map((color) {
              final isSelected = _shapeColor == color;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _shapeColor = color;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.white : Colors.transparent,
                      width: 2.5,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: color.withValues(alpha: 0.5),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                          ]
                        : null,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // BUILD TASKS BOARD
  Widget _buildTasksBoard(ThemeData theme) {
    final cardColor = theme.brightness == Brightness.dark
        ? const Color(0xFF1E2230)
        : const Color(0xFFF1F5F9);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          // Input Form
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _taskController,
                  decoration: InputDecoration(
                    hintText: 'New State Task...',
                    hintStyle: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 13,
                    ),
                    filled: true,
                    fillColor: theme.brightness == Brightness.dark
                        ? const Color(0xFF0F121C)
                        : const Color(0xFFE2E8F0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _addTask,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Tasks List (Stateful dynamic elements)
          if (_taskList.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                'No tasks left! Add more above.',
                style: TextStyle(
                  color: Colors.grey.shade500,
                  fontStyle: FontStyle.italic,
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _taskList.length,
              itemBuilder: (context, index) {
                final task = _taskList[index];
                final isCompleted = task['completed'] as bool;

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: theme.brightness == Brightness.dark
                        ? const Color(0xFF0F121C)
                        : const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    dense: true,
                    leading: Checkbox(
                      value: isCompleted,
                      onChanged: (_) => _toggleTask(index),
                      activeColor: theme.colorScheme.primary,
                    ),
                    title: Text(
                      task['title'],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        decoration: isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        color: isCompleted
                            ? Colors.grey.shade500
                            : theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.redAccent,
                        size: 18,
                      ),
                      onPressed: () => _deleteTask(index),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
