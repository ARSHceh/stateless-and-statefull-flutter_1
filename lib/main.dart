import 'package:flutter/material.dart';
import 'package:widget_showcase/screens/stateful_widgets_tab.dart';
import 'package:widget_showcase/screens/stateless_widgets_tab.dart';

void main() {
  runApp(const MyApp());
}

/// The root of the application, made as a StatefulWidget to manage the global theme state.
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Global App State: Active Theme Index
  int _activeThemeIndex = 0;

  void _changeTheme(int index) {
    setState(() {
      _activeThemeIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Generate ThemeData dynamically based on activeThemeIndex state
    ThemeData appTheme;
    switch (_activeThemeIndex) {
      case 1: // Royal Gold
        appTheme = ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          primaryColor: const Color(0xFFFFD700),
          scaffoldBackgroundColor: const Color(0xFF0E131F),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFFFFD700),
            secondary: Color(0xFFE2E8F0),
            surface: Color(0xFF1E2638),
            onSurface: Color(0xFFE2E8F0),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF0E131F),
            foregroundColor: Color(0xFFFFD700),
            elevation: 0,
          ),
        );
        break;
      case 2: // Emerald Forest
        appTheme = ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          primaryColor: const Color(0xFF2ECC71),
          scaffoldBackgroundColor: const Color(0xFF08120F),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFF2ECC71),
            secondary: Color(0xFF00FFCC),
            surface: Color(0xFF11221D),
            onSurface: Color(0xFFE8F8F5),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF08120F),
            foregroundColor: Color(0xFF2ECC71),
            elevation: 0,
          ),
        );
        break;
      case 0: // Cyber Neon (Default)
      default:
        appTheme = ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          primaryColor: const Color(0xFFFF007F),
          scaffoldBackgroundColor: const Color(0xFF0B0E14),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFFFF007F),
            secondary: Color(0xFF00E5FF),
            surface: Color(0xFF161B26),
            onSurface: Color(0xFFF1F5F9),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF0B0E14),
            foregroundColor: Color(0xFFFF007F),
            elevation: 0,
          ),
        );
        break;
    }

    return MaterialApp(
      title: 'Widgets Lab Showcase',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: ShowcaseHome(
        activeThemeIndex: _activeThemeIndex,
        onThemeChange: _changeTheme,
      ),
    );
  }
}

class ShowcaseHome extends StatelessWidget {
  final int activeThemeIndex;
  final Function(int) onThemeChange;

  const ShowcaseHome({
    super.key,
    required this.activeThemeIndex,
    required this.onThemeChange,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.science, color: colorScheme.primary, size: 24),
              const SizedBox(width: 8),
              Text(
                'WIDGETS LAB',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
          bottom: TabBar(
            indicatorColor: colorScheme.primary,
            labelColor: colorScheme.primary,
            unselectedLabelColor: Colors.grey.shade500,
            indicatorWeight: 3,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
              fontSize: 13,
            ),
            tabs: const [
              Tab(
                icon: Icon(Icons.widgets_outlined, size: 20),
                text: 'STATELESS',
              ),
              Tab(icon: Icon(Icons.bolt, size: 20), text: 'STATEFUL'),
            ],
          ),
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                theme.scaffoldBackgroundColor,
                theme.colorScheme.surface.withValues(alpha: 0.4),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: TabBarView(
            physics: const BouncingScrollPhysics(),
            children: [
              const StatelessWidgetsTab(),
              StatefulWidgetsTab(
                activeThemeIndex: activeThemeIndex,
                onThemeChange: onThemeChange,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
