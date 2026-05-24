import 'package:flutter/material.dart';

/// A premium, highly educational tab explaining and demonstrating Stateless Widgets.
class StatelessWidgetsTab extends StatelessWidget {
  const StatelessWidgetsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Elegant Header Card explaining Stateless Widgets
          const StatelessHeaderCard(
            title: 'Stateless Widgets',
            description:
                'These widgets are completely immutable. They depend strictly on the configuration information passed into their constructor by their parent. They have no internal state and cannot change dynamically by themselves.',
            gradientColors: [Color(0xFF3A7BD5), Color(0xFF3A6073)],
          ),
          const SizedBox(height: 28),

          Text(
            'Core Characteristics',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),

          // Custom Stateless Grid/List of characteristics
          const StatelessFeatureItem(
            icon: Icons.lock_outline,
            title: 'Immutable Properties',
            description:
                'All properties (variables) in a stateless widget must be marked as \'final\' or \'const\'.',
            accentColor: Color(0xFF00E5FF),
          ),
          const SizedBox(height: 12),
          const StatelessFeatureItem(
            icon: Icons.flash_on_outlined,
            title: 'Lightweight & High Performance',
            description:
                'Extremely cheap to build, destroy, and rebuild. Excellent for static layouts, badges, and structural UI elements.',
            accentColor: Color(0xFFFF007F),
          ),
          const SizedBox(height: 12),
          const StatelessFeatureItem(
            icon: Icons.settings_backup_restore_outlined,
            title: 'Parent-Driven Rendering',
            description:
                'They only update if their parent widget rebuilds them with different input parameters.',
            accentColor: Color(0xFF2ECC71),
          ),
          const SizedBox(height: 28),

          Text(
            'Under the Hood (Code Anatomy)',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),

          // Stylized code container
          const StatelessCodeSnippetCard(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

/// A premium gradient header card that is a stateless widget.
class StatelessHeaderCard extends StatelessWidget {
  final String title;
  final String description;
  final List<Color> gradientColors;

  const StatelessHeaderCard({
    super.key,
    required this.title,
    required this.description,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Subtle circular background accent
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.06),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.widgets_outlined,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// An elegant feature detail item that is stateless.
class StatelessFeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color accentColor;

  const StatelessFeatureItem({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = theme.brightness == Brightness.dark
        ? const Color(0xFF1E2230)
        : const Color(0xFFF1F5F9);

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.brightness == Brightness.dark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.black.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: accentColor, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.brightness == Brightness.dark
                        ? Colors.white70
                        : Colors.black87,
                    height: 1.4,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A beautiful container that displays a code snippet with highlighting.
class StatelessCodeSnippetCard extends StatelessWidget {
  const StatelessCodeSnippetCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final codeBg = theme.brightness == Brightness.dark
        ? const Color(0xFF0F121C)
        : const Color(0xFFE2E8F0);

    const codeContent = '''class MyCard extends StatelessWidget {
  final String text; // Must be final
  
  const MyCard({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(text), // Static rendering
    );
  }
}''';

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: codeBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.brightness == Brightness.dark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar of Code Window
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: theme.brightness == Brightness.dark
                  ? const Color(0xFF161A28)
                  : const Color(0xFFCBD5E1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                // Window circle decorations
                _buildDot(Colors.red.shade400),
                const SizedBox(width: 6),
                _buildDot(Colors.amber.shade400),
                const SizedBox(width: 6),
                _buildDot(Colors.green.shade400),
                const SizedBox(width: 12),
                Text(
                  'stateless_card.dart',
                  style: TextStyle(
                    fontFamily: 'Courier',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: theme.brightness == Brightness.dark
                        ? Colors.white60
                        : Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          // Code Text Area
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                codeContent,
                style: TextStyle(
                  fontFamily: 'Courier',
                  fontSize: 13,
                  height: 1.5,
                  color: theme.brightness == Brightness.dark
                      ? const Color(0xFF9ECE6A)
                      : const Color(0xFF0F766E),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(Color color) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
