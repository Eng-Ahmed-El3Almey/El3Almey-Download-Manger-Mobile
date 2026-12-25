import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const El3AlmeyApp());
}

class AppColors {
  static const background = Color(0xFF061A33);
  static const surface = Color(0xFF102B4D);
  static const surfaceAlt = Color(0xFF17385F);
  static const blue = Color(0xFF168BFF);
  static const blueDark = Color(0xFF0B4D91);
  static const text = Color(0xFFF2F7FC);
  static const muted = Color(0xFFA7BBD4);
  static const green = Color(0xFF36D399);
  static const orange = Color(0xFFFFB454);
  static const red = Color(0xFFFF6B78);
}

class El3AlmeyApp extends StatelessWidget {
  const El3AlmeyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'El3Almey Download Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.blue,
          brightness: Brightness.dark,
          surface: AppColors.surface,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.text,
          elevation: 0,
          centerTitle: false,
        ),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Color(0xFF081F3B),
          indicatorColor: AppColors.blueDark,
          height: 70,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.background,
          hintStyle: const TextStyle(color: AppColors.muted),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 15,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: const BorderSide(color: Color(0xFF263B51)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: const BorderSide(color: AppColors.blue, width: 1.4),
          ),
        ),
      ),
      home: const AppSplashScreen(),
    );
  }
}


class AppSplashScreen extends StatefulWidget {
  const AppSplashScreen({super.key});
  @override
  State<AppSplashScreen> createState() => _AppSplashScreenState();
}

class _AppSplashScreenState extends State<AppSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _scale = Tween<double>(begin: .78, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const MainShell(),
          transitionsBuilder: (_, animation, __, child) => FadeTransition(opacity: animation, child: child),
          transitionDuration: const Duration(milliseconds: 350),
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0A3976), AppColors.background, Color(0xFF03132B)],
        ),
      ),
      child: SafeArea(
        child: FadeTransition(
          opacity: _fade,
          child: ScaleTransition(
            scale: _scale,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Spacer(),
                AppLogo(size: 148, glow: true),
                SizedBox(height: 28),
                Text('El3Almey', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900)),
                SizedBox(height: 5),
                Text('Download Manager', style: TextStyle(fontSize: 17, color: Color(0xFFDCEBFF), fontWeight: FontWeight.w600)),
                Spacer(),
                Text('Download Faster. Enjoy More.', style: TextStyle(color: Color(0xFFD2E4FF), fontSize: 13)),
                SizedBox(height: 25),
                SizedBox(width: 26, height: 26, child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.blue)),
                SizedBox(height: 12),
                Text('Initializing...', style: TextStyle(color: AppColors.muted, fontSize: 12)),
                SizedBox(height: 35),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 42, this.glow = false});
  final double size;
  final bool glow;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF71CEFF), AppColors.blue, Color(0xFF0755B5)],
      ),
      border: Border.all(color: const Color(0xFFB7E5FF), width: size * .025),
      boxShadow: glow ? [BoxShadow(color: AppColors.blue.withOpacity(.45), blurRadius: 30, spreadRadius: 4)] : null,
    ),
    child: Icon(Icons.download_rounded, color: Colors.white, size: size * .62),
  );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selected = 0;

  static const titles = [
    'Dashboard',
    'Downloads',
    'Playlists',
    'Media Player',
    'History',
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const DashboardScreen(),
      const EmptyPage(
        icon: Icons.downloading_rounded,
        title: 'No downloads yet',
        message: 'Your active and completed downloads will appear here.',
      ),
      const EmptyPage(
        icon: Icons.queue_music_rounded,
        title: 'No playlists yet',
        message: 'Your playlist downloads will appear here.',
      ),
      const EmptyPage(
        icon: Icons.play_circle_outline_rounded,
        title: 'Your media library is empty',
        message: 'Downloaded media will be available here for playback.',
      ),
      const EmptyPage(
        icon: Icons.history_rounded,
        title: 'No download history',
        message: 'Your completed and failed download records will appear here.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            const AppLogo(size: 38),
            const SizedBox(width: 11),
            Text(
              titles[selected],
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              backgroundColor: AppColors.surface,
              showDragHandle: true,
              builder: (_) => const SettingsSheet(),
            ),
            icon: const Icon(Icons.settings_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(index: selected, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (value) => setState(() => selected = value),
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.blueDark,
        height: 70,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            selectedIcon: Icon(Icons.grid_view_rounded, color: AppColors.blue),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.download_outlined),
            selectedIcon: Icon(Icons.download_rounded, color: AppColors.blue),
            label: 'Downloads',
          ),
          NavigationDestination(
            icon: Icon(Icons.queue_music_outlined),
            selectedIcon: Icon(Icons.queue_music_rounded, color: AppColors.blue),
            label: 'Playlists',
          ),
          NavigationDestination(
            icon: Icon(Icons.play_circle_outline_rounded),
            selectedIcon: Icon(Icons.play_circle_fill_rounded, color: AppColors.blue),
            label: 'Player',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_rounded),
            selectedIcon: Icon(Icons.history_rounded, color: AppColors.blue),
            label: 'History',
          ),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final urlController = TextEditingController();
  String type = 'Video';

  @override
  void dispose() {
    urlController.dispose();
    super.dispose();
  }

  void startDownload() {
    final url = Uri.tryParse(urlController.text.trim());
    if (url == null || !url.hasScheme || url.host.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid video or playlist URL.')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'The interface is ready. The Android download engine is not connected yet.',
        ),
        duration: Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        const Text(
          'Everything in one place',
          style: TextStyle(color: AppColors.muted, fontSize: 13),
        ),
        const SizedBox(height: 5),
        const Text(
          'Welcome back',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 27,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 21),
        const Row(
          children: [
            Expanded(
              child: StatCard(
                title: 'Total',
                value: '0',
                icon: Icons.video_library_outlined,
                color: AppColors.blue,
              ),
            ),
            SizedBox(width: 11),
            Expanded(
              child: StatCard(
                title: 'Active',
                value: '0',
                icon: Icons.downloading_rounded,
                color: AppColors.orange,
              ),
            ),
          ],
        ),
        const SizedBox(height: 11),
        const Row(
          children: [
            Expanded(
              child: StatCard(
                title: 'Completed',
                value: '0',
                icon: Icons.check_circle_outline_rounded,
                color: AppColors.green,
              ),
            ),
            SizedBox(width: 11),
            Expanded(
              child: StatCard(
                title: 'Failed',
                value: '0',
                icon: Icons.error_outline_rounded,
                color: AppColors.red,
              ),
            ),
          ],
        ),
        const SizedBox(height: 23),
        const SectionHeading(
          title: 'Quick Download',
          subtitle: 'Paste a link to get started',
        ),
        const SizedBox(height: 13),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: const Color(0xFF20364D)),
          ),
          child: Column(
            children: [
              TextField(
                controller: urlController,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(
                  hintText: 'Paste video or playlist URL',
                  prefixIcon: Icon(Icons.link_rounded, color: AppColors.blue),
                ),
              ),
              const SizedBox(height: 13),
              Row(
                children: [
                  Expanded(
                    child: TypeButton(
                      title: 'Video',
                      icon: Icons.videocam_outlined,
                      selected: type == 'Video',
                      onTap: () => setState(() => type = 'Video'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TypeButton(
                      title: 'Audio',
                      icon: Icons.headphones_rounded,
                      selected: type == 'Audio',
                      onTap: () => setState(() => type = 'Audio'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Format & quality',
                          style: TextStyle(color: AppColors.muted, fontSize: 12),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'MP4  ·  1080p',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () => showModalBottomSheet<void>(
                      context: context,
                      backgroundColor: AppColors.surface,
                      showDragHandle: true,
                      builder: (_) => const AdvancedOptionsSheet(),
                    ),
                    child: const Text('Advanced options'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 51,
                child: FilledButton.icon(
                  onPressed: startDownload,
                  icon: const Icon(Icons.download_rounded),
                  label: const Text(
                    'Start Download',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 23),
        const SectionHeading(
          title: 'Overview',
          subtitle: 'Your device at a glance',
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: const Color(0xFF20364D)),
          ),
          child: const Column(
            children: [
              Row(
                children: [
                  Icon(Icons.speed_rounded, color: AppColors.blue),
                  SizedBox(width: 10),
                  Expanded(child: Text('Download speed')),
                  Text('0 KB/s', style: TextStyle(fontWeight: FontWeight.w700)),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Divider(height: 1, color: Color(0xFF263B51)),
              ),
              Row(
                children: [
                  Icon(Icons.storage_rounded, color: AppColors.blue),
                  SizedBox(width: 10),
                  Expanded(child: Text('Storage used')),
                  Text(
                    'Not available yet',
                    style: TextStyle(color: AppColors.muted, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 23),
        const SectionHeading(
          title: 'Recent downloads',
          subtitle: 'Your latest activity',
        ),
        const SizedBox(height: 12),
        const EmptyState(
          icon: Icons.download_for_offline_outlined,
          title: 'No downloads yet',
          message: 'Your downloaded videos and audio will appear here.',
        ),
      ],
    );
  }
}

class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF20364D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 19),
              const Spacer(),
              Text(
                value,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 11),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 3),
        Text(subtitle, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
      ],
    );
  }
}

class TypeButton extends StatelessWidget {
  const TypeButton({
    super.key,
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.blueDark : AppColors.background,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? AppColors.blue : const Color(0xFF263B51),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: selected ? AppColors.blue : AppColors.muted),
              const SizedBox(width: 7),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: selected ? AppColors.text : AppColors.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EmptyPage extends StatelessWidget {
  const EmptyPage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: EmptyState(icon: icon, title: title, message: message),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 68,
          height: 68,
          decoration: const BoxDecoration(
            color: AppColors.blueDark,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.blue, size: 31),
        ),
        const SizedBox(height: 15),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 7),
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 13,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class AdvancedOptionsSheet extends StatelessWidget {
  const AdvancedOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(22, 8, 22, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Advanced options', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
            SizedBox(height: 5),
            Text(
              'Additional download preferences.',
              style: TextStyle(color: AppColors.muted),
            ),
            SizedBox(height: 18),
            SettingsRow(
              icon: Icons.subtitles_outlined,
              title: 'Subtitles',
              subtitle: 'Subtitle controls will be connected to the download engine.',
            ),
            SettingsRow(
              icon: Icons.playlist_play_rounded,
              title: 'Playlist options',
              subtitle: 'Playlist controls will be enabled for playlist links.',
            ),
            SettingsRow(
              icon: Icons.high_quality_outlined,
              title: 'Video quality',
              subtitle: 'Quality selection will be added in the next interface step.',
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsSheet extends StatelessWidget {
  const SettingsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(22, 8, 22, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Settings', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
            SizedBox(height: 18),
            SettingsRow(
              icon: Icons.palette_outlined,
              title: 'Appearance',
              subtitle: 'Dark theme',
            ),
            SettingsRow(
              icon: Icons.folder_outlined,
              title: 'Storage',
              subtitle: 'Download location and file management',
            ),
            SettingsRow(
              icon: Icons.info_outline_rounded,
              title: 'About',
              subtitle: 'El3Almey Download Manager · Mobile',
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.blueDark,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.blue, size: 21),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 12,
                    height: 1.4,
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
