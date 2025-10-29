import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '1_personal_profile/profile_screen.dart';
import '2_todo_app/todo_screen.dart';
import '3_news_reader/news_screen.dart';
import '4_chat_ui/chat_screen.dart';
import '5_note_app/notes_screen.dart';
import '5_note_app/note_provider.dart';
import '6_weather_app/weather_screen.dart';
import '7_expense_tracker/expense_screen.dart';
import '8_photo_gallery/gallery_screen.dart';
import '9_reminder_app/reminder_screen.dart';
import '10_firebase_login/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => NoteProvider())],
      child: MaterialApp(
        title: 'Flutter Projects',
        debugShowCheckedModeBanner: false,
        themeMode: _themeMode,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.light,
          ),
          cardTheme: const CardThemeData(elevation: 2),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.dark,
          ),
          cardTheme: const CardThemeData(elevation: 2),
        ),
        home: ProjectListScreen(
          onToggleTheme: _toggleTheme,
          themeMode: _themeMode,
        ),
      ),
    );
  }
}

class ProjectListScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const ProjectListScreen({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text('FlutterProjects'),
            actions: [
              IconButton(
                icon: Icon(
                  themeMode == ThemeMode.light
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                ),
                onPressed: onToggleTheme,
                tooltip: 'Toggle Theme',
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildProjectCard(
                  context,
                  icon: Icons.person_rounded,
                  title: 'Personal Profile',
                  subtitle: 'Responsive UI with dark mode',
                  color: Colors.blue,
                  screen: const ProfileScreen(),
                ),
                const SizedBox(height: 16),
                _buildProjectCard(
                  context,
                  icon: Icons.check_circle_outline_rounded,
                  title: 'Todo App',
                  subtitle: 'Local state management',
                  color: Colors.green,
                  screen: const TodoScreen(),
                ),
                const SizedBox(height: 16),
                _buildProjectCard(
                  context,
                  icon: Icons.article_rounded,
                  title: 'News Reader',
                  subtitle: 'REST API integration',
                  color: Colors.orange,
                  screen: const NewsScreen(),
                ),
                const SizedBox(height: 16),
                _buildProjectCard(
                  context,
                  icon: Icons.chat_bubble_rounded,
                  title: 'Chat UI Clone',
                  subtitle: 'Complex scrolling layout',
                  color: Colors.purple,
                  screen: const ChatScreen(),
                ),
                const SizedBox(height: 16),
                _buildProjectCard(
                  context,
                  icon: Icons.note_rounded,
                  title: 'Note App',
                  subtitle: 'Provider state management',
                  color: Colors.teal,
                  screen: const NotesScreen(),
                ),
                const SizedBox(height: 16),
                _buildProjectCard(
                  context,
                  icon: Icons.wb_sunny_rounded,
                  title: 'Weather App',
                  subtitle: 'API integration and animations',
                  color: Colors.cyan,
                  screen: const WeatherScreen(),
                ),
                const SizedBox(height: 16),
                _buildProjectCard(
                  context,
                  icon: Icons.pie_chart_rounded,
                  title: 'Expense Tracker',
                  subtitle: 'Data visualization',
                  color: Colors.indigo,
                  screen: const ExpenseScreen(),
                ),
                const SizedBox(height: 16),
                _buildProjectCard(
                  context,
                  icon: Icons.photo_library_rounded,
                  title: 'Photo Gallery',
                  subtitle: 'Grid layout and image loading',
                  color: Colors.pink,
                  screen: const GalleryScreen(),
                ),
                const SizedBox(height: 16),
                _buildProjectCard(
                  context,
                  icon: Icons.alarm_rounded,
                  title: 'Reminder App',
                  subtitle: 'Local notifications',
                  color: Colors.lime,
                  screen: const ReminderScreen(),
                ),
                const SizedBox(height: 16),
                _buildProjectCard(
                  context,
                  icon: Icons.login_rounded,
                  title: 'Firebase Login',
                  subtitle: 'Authentication with Firebase',
                  color: Colors.red,
                  screen: const FirebaseLoginScreen(),
                ),
              
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required Widget screen,
  }) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme.of(context).textTheme.bodySmall?.color,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18,
                color: Theme.of(context).textTheme.bodySmall?.color,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
