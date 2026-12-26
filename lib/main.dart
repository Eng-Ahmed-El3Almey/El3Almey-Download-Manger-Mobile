import 'dart:async';

import 'package:flutter/material.dart';

import 'services/download_engine.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const El3AlmeyApp());
}

class AppColors {
  static const background = Color(0xFF061A33);
  static const backgroundDeep = Color(0xFF041326);
  static const surface = Color(0xFF102B4D);
  static const surfaceRaised = Color(0xFF143457);
  static const surfaceAlt = Color(0xFF17385F);
  static const blue = Color(0xFF1F7BFF);
  static const blueLight = Color(0xFF77B7FF);
  static const bluePale = Color(0xFFB7D9FF);
  static const blueDark = Color(0xFF123F78);
  static const text = Color(0xFFF2F7FC);
  static const muted = Color(0xFFA7BBD4);
  static const subtle = Color(0xFF718BA8);
  static const border = Color(0xFF254363);
  static const green = Color(0xFF36D399);
  static const orange = Color(0xFFFFB454);
  static const red = Color(0xFFFF6B78);
}

class El3AlmeyApp extends StatelessWidget {
  const El3AlmeyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const scheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.blue,
      onPrimary: Colors.white,
      secondary: AppColors.blueLight,
      onSecondary: AppColors.background,
      error: AppColors.red,
      onError: Colors.white,
      surface: AppColors.surface,
      onSurface: AppColors.text,
    );
    return MaterialApp(
      title: 'El3Almey Download Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: scheme,
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.text,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: AppColors.surface,
          indicatorColor: AppColors.blue.withValues(alpha: .18),
          height: 72,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          iconTheme: WidgetStateProperty.resolveWith((states) => IconThemeData(
            color: states.contains(WidgetState.selected) ? AppColors.blueLight : AppColors.muted,
            size: 22,
          )),
          labelTextStyle: WidgetStateProperty.resolveWith((states) => TextStyle(
            color: states.contains(WidgetState.selected) ? AppColors.text : AppColors.muted,
            fontSize: 11,
            fontWeight: states.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
          )),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.backgroundDeep,
          hintStyle: const TextStyle(color: AppColors.subtle, fontSize: 13),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          prefixIconColor: AppColors.blueLight,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: AppColors.border)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: AppColors.blue, width: 1.5)),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: AppColors.surfaceRaised,
          contentTextStyle: const TextStyle(color: AppColors.text),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        dividerTheme: const DividerThemeData(color: AppColors.border, thickness: 1, space: 1),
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
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _scale = Tween<double>(begin: .84, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const MainShell(),
          transitionsBuilder: (_, animation, __, child) =>
              FadeTransition(opacity: animation, child: child),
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
        backgroundColor: AppColors.background,
        body: SizedBox.expand(
          child: DecoratedBox(
            decoration: const BoxDecoration(color: AppColors.background),
            child: SafeArea(
              child: FadeTransition(
                opacity: _fade,
                child: ScaleTransition(
                  scale: _scale,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Spacer(),
                      AppLogo(size: 142, glow: true),
                      SizedBox(height: 27),
                      Text(
                        'El3Almey',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          letterSpacing: .3,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'DOWNLOAD MANAGER',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.bluePale,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2.8,
                        ),
                      ),
                      Spacer(),
                      Text(
                        'Download Faster. Enjoy More.',
                        style: TextStyle(color: AppColors.muted, fontSize: 13),
                      ),
                      SizedBox(height: 24),
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.3,
                          color: AppColors.blueLight,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Initializing...',
                        style: TextStyle(color: AppColors.subtle, fontSize: 12),
                      ),
                      SizedBox(height: 34),
                    ],
                  ),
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
      gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppColors.blueLight, AppColors.blue]),
      border: Border.all(color: AppColors.bluePale.withValues(alpha: .85), width: size * .025),
      boxShadow: glow ? [BoxShadow(color: AppColors.blue.withValues(alpha: .35), blurRadius: 28, spreadRadius: 3)] : null,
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
  static const titles = ['Dashboard', 'Downloads', 'Playlists', 'Media Player', 'History'];

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardScreen(onOpenDownloads: () => setState(() => selected = 1)),
      const DownloadsScreen(),
      const PlaylistsScreen(),
      const PlayerScreen(),
      const HistoryScreen(),
    ];
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(children: [
          const AppLogo(size: 36),
          const SizedBox(width: 11),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(titles[selected], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const Text('EL3ALMEY DOWNLOAD MANAGER', style: TextStyle(fontSize: 8, letterSpacing: 1.15, color: AppColors.subtle, fontWeight: FontWeight.w700)),
          ]),
        ]),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              backgroundColor: AppColors.surface,
              isScrollControlled: true,
              showDragHandle: true,
              builder: (_) => const SettingsSheet(),
            ),
            icon: const Icon(Icons.tune_rounded),
          ),
          const SizedBox(width: 7),
        ],
      ),
      body: IndexedStack(index: selected, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (value) => setState(() => selected = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.downloading_rounded), label: 'Downloads'),
          NavigationDestination(icon: Icon(Icons.queue_music_rounded), label: 'Playlists'),
          NavigationDestination(icon: Icon(Icons.play_circle_outline_rounded), label: 'Player'),
          NavigationDestination(icon: Icon(Icons.history_rounded), label: 'History'),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onOpenDownloads});
  final VoidCallback onOpenDownloads;

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 18, 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF174D8C), AppColors.surface, AppColors.surface],
              ),
              border: Border.all(color: AppColors.blue.withValues(alpha: .28)),
            ),
            child: Row(children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'WELCOME BACK',
                      style: TextStyle(
                        color: AppColors.bluePale,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.8,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Your downloads,\none place.',
                      style: TextStyle(
                        fontSize: 23,
                        height: 1.18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Manage your video and audio library.',
                      style: TextStyle(color: AppColors.muted, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  color: AppColors.blue.withValues(alpha: .16),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.blueLight.withValues(alpha: .35),
                  ),
                ),
                child: const Icon(
                  Icons.cloud_download_rounded,
                  color: AppColors.blueLight,
                  size: 39,
                ),
              ),
            ]),
          ),
          const SizedBox(height: 22),
          const SectionHeading(
            title: 'Your activity',
            subtitle: 'A quick look at your download library',
          ),
          const SizedBox(height: 12),
          const Row(children: [
            Expanded(
              child: StatCard(
                title: 'Total',
                value: '0',
                icon: Icons.video_library_outlined,
                color: AppColors.blueLight,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: StatCard(
                title: 'Active',
                value: '0',
                icon: Icons.downloading_rounded,
                color: AppColors.orange,
              ),
            ),
          ]),
          const SizedBox(height: 10),
          const Row(children: [
            Expanded(
              child: StatCard(
                title: 'Completed',
                value: '0',
                icon: Icons.check_circle_outline_rounded,
                color: AppColors.green,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: StatCard(
                title: 'Failed',
                value: '0',
                icon: Icons.error_outline_rounded,
                color: AppColors.red,
              ),
            ),
          ]),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(children: [
                  Icon(Icons.add_circle_outline_rounded,
                      color: AppColors.blueLight, size: 21),
                  SizedBox(width: 9),
                  Text(
                    'Start a new download',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                ]),
                const SizedBox(height: 7),
                const Text(
                  'Add a video or playlist, choose quality and manage every download from one place.',
                  style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 12,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton.icon(
                    onPressed: onOpenDownloads,
                    icon: const Icon(Icons.download_rounded),
                    label: const Text(
                      'Open Downloads',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const SectionHeading(
            title: 'Device overview',
            subtitle: 'Live information appears when the Android engine is connected',
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: const Column(children: [
              _InfoLine(
                icon: Icons.speed_rounded,
                title: 'Download speed',
                value: 'Not connected',
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 13),
                child: Divider(),
              ),
              _InfoLine(
                icon: Icons.storage_rounded,
                title: 'Storage used',
                value: 'Not available',
              ),
            ]),
          ),
          const SizedBox(height: 22),
          const SectionHeading(
            title: 'Recent downloads',
            subtitle: 'Your latest activity',
          ),
          const SizedBox(height: 12),
          const EmptyState(
            icon: Icons.download_for_offline_outlined,
            title: 'Nothing here yet',
            message: 'Your downloaded videos and audio will appear here.',
          ),
        ],
      );
}

class _ChoiceField extends StatelessWidget {
  const _ChoiceField({required this.label, required this.value, required this.onTap});
  final String label;
  final String value;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(14),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
      decoration: BoxDecoration(color: AppColors.backgroundDeep, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label.toUpperCase(), style: const TextStyle(color: AppColors.subtle, fontSize: 9, letterSpacing: 1.1, fontWeight: FontWeight.w800)),
        const SizedBox(height: 5),
        Row(children: [Expanded(child: Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700))), const Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: AppColors.blueLight)]),
      ]),
    ),
  );
}

Future<void> _showChoice(BuildContext context, String title, List<String> values, ValueChanged<String> onSelected) async {
  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surface,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(child: Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Choose $title', style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        ...values.map((value) => ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
          trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
          onTap: () { onSelected(value); Navigator.pop(sheetContext); },
        )),
      ]),
    )),
  );
}

class StatCard extends StatelessWidget {
  const StatCard({super.key, required this.title, required this.value, required this.icon, required this.color});
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(17), border: Border.all(color: AppColors.border)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Container(width: 32, height: 32, decoration: BoxDecoration(color: color.withValues(alpha: .13), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: color, size: 18)),
        const Spacer(),
        Text(value, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
      ]),
      const SizedBox(height: 11),
      Text(title, style: const TextStyle(color: AppColors.muted, fontSize: 11, fontWeight: FontWeight.w600)),
    ]),
  );
}

class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.title, required this.subtitle});
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, letterSpacing: -.2)),
    const SizedBox(height: 4),
    Text(subtitle, style: const TextStyle(color: AppColors.muted, fontSize: 11, height: 1.35)),
  ]);
}

class TypeButton extends StatelessWidget {
  const TypeButton({super.key, required this.title, required this.icon, required this.selected, required this.onTap});
  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: selected ? AppColors.blue.withValues(alpha: .15) : AppColors.backgroundDeep,
    borderRadius: BorderRadius.circular(13),
    child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(13), child: Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(13), border: Border.all(color: selected ? AppColors.blue : AppColors.border)),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, size: 18, color: selected ? AppColors.blueLight : AppColors.muted),
        const SizedBox(width: 7),
        Text(title, style: TextStyle(fontWeight: FontWeight.w700, color: selected ? AppColors.text : AppColors.muted)),
      ]),
    )),
  );
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.icon, required this.title, required this.value});
  final IconData icon;
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) => Row(children: [
    Container(width: 34, height: 34, decoration: BoxDecoration(color: AppColors.blue.withValues(alpha: .12), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: AppColors.blueLight, size: 18)),
    const SizedBox(width: 11),
    Expanded(child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
    Text(value, style: const TextStyle(color: AppColors.muted, fontSize: 11, fontWeight: FontWeight.w600)),
  ]);
}

class DownloadsScreen extends StatefulWidget {
  const DownloadsScreen({super.key});

  @override
  State<DownloadsScreen> createState() => _DownloadsScreenState();
}

class _DownloadsScreenState extends State<DownloadsScreen> {
  final urlController = TextEditingController();
  final customNameController = TextEditingController();
  String mediaType = 'Video';
  String videoFormat = 'MP4';
  String audioFormat = 'MP3';
  String videoQuality = '1080p';
  String audioQuality = '192 kbps';
  String filter = 'All';
  String existingFileAction = 'Skip existing files';
  final Set<String> selectedSubtitleFormats = {'SRT'};
  Map<String, dynamic>? analyzedInfo;
  bool isAnalyzing = false;
  bool isDownloading = false;
  double downloadProgress = 0;
  String? activeProcessId;
  String? downloadMessage;
  StreamSubscription<Map<String, dynamic>>? progressSubscription;

  bool advancedExpanded = false;
  bool subtitleOnly = false;
  bool includeSubtitles = false;
  bool includeThumbnail = true;
  bool includeChapters = false;
  bool createPlaylistSubfolder = true;
  bool numberPlaylistItems = false;
  bool createM3u = false;
  bool trackPlaylist = false;
  bool useCustomName = false;

  @override
  void initState() {
    super.initState();
    progressSubscription = DownloadEngine.progress.listen((event) {
      if (!mounted) return;
      final status = event['status'] as String?;
      setState(() {
        if (status == 'progress') {
          downloadProgress = ((event['progress'] as num?)?.toDouble() ?? 0).clamp(0, 100).toDouble();
        } else if (status == 'completed') {
          isDownloading = false;
          downloadProgress = 100;
          downloadMessage = 'Download completed successfully.';
          activeProcessId = null;
        } else if (status == 'failed') {
          isDownloading = false;
          downloadMessage = event['message']?.toString() ?? 'Download failed.';
          activeProcessId = null;
        }
      });
      if (status == 'completed' || status == 'failed') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(downloadMessage ?? 'Download finished.')),
        );
      }
    });
  }

  @override
  void dispose() {
    progressSubscription?.cancel();
    urlController.dispose();
    customNameController.dispose();
    super.dispose();
  }

  Future<void> analyzeLink() async {
    final url = urlController.text.trim();
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid video or playlist URL.')),
      );
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      isAnalyzing = true;
      analyzedInfo = null;
      downloadMessage = null;
    });
    try {
      final info = await DownloadEngine.analyze(url);
      if (!mounted) return;
      setState(() {
        analyzedInfo = info;
        isAnalyzing = false;
      });
      final formats = (info['formats'] as List?)?.length ?? 0;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Link analyzed. $formats formats found.')),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => isAnalyzing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Analysis failed: $error'), duration: const Duration(seconds: 6)),
      );
    }
  }

  Future<void> startDownload() async {
    final info = analyzedInfo;
    if (info == null || isDownloading) return;
    final formats = (info['formats'] as List? ?? const [])
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
    String? formatId;
    if (mediaType == 'Video') {
      final targetHeight = int.tryParse(videoQuality.replaceAll('p', ''));
      final candidates = formats.where((item) {
        final height = (item['height'] as num?)?.toInt() ?? 0;
        final codec = item['vcodec']?.toString() ?? 'none';
        return height > 0 && codec != 'none' &&
            (targetHeight == null || videoQuality == 'Best available' || height <= targetHeight);
      }).toList()
        ..sort((a, b) => ((b['height'] as num?)?.toInt() ?? 0)
            .compareTo((a['height'] as num?)?.toInt() ?? 0));
      if (candidates.isNotEmpty) formatId = candidates.first['formatId']?.toString();
    }
    final extension = mediaType == 'Video' ? videoFormat.toLowerCase() : audioFormat.toLowerCase();
    setState(() {
      isDownloading = true;
      downloadProgress = 0;
      downloadMessage = 'Preparing download...';
    });
    try {
      final processId = await DownloadEngine.download(
        url: urlController.text.trim(),
        mediaType: mediaType,
        extension: extension,
        formatId: formatId,
        customName: useCustomName ? customNameController.text.trim() : null,
        audioQuality: '${audioQuality.split(' ').first}K',
      );
      if (!mounted) return;
      setState(() {
        activeProcessId = processId;
        downloadMessage = 'Downloading to the app Downloads folder.';
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => isDownloading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not start download: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isVideo = mediaType == 'Video';
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
      children: [
        const SectionHeading(
          title: 'Add a download',
          subtitle: 'Analyze a video or playlist and configure every detail',
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'VIDEO OR PLAYLIST URL',
                style: TextStyle(
                  color: AppColors.bluePale,
                  fontSize: 10,
                  letterSpacing: 1.25,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 9),
              TextField(
                controller: urlController,
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.go,
                onSubmitted: (_) => analyzeLink(),
                decoration: const InputDecoration(
                  hintText: 'Paste a video or playlist link',
                  prefixIcon: Icon(Icons.link_rounded),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton.icon(
                  onPressed: isAnalyzing ? null : analyzeLink,
                  icon: isAnalyzing
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.manage_search_rounded),
                  label: Text(
                    isAnalyzing ? 'Analyzing...' : 'Analyze Link',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              if (analyzedInfo != null) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.backgroundDeep,
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(color: AppColors.blue.withValues(alpha: .35)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(analyzedInfo!['title']?.toString() ?? 'Media found',
                        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                      if ((analyzedInfo!['uploader']?.toString() ?? '').isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(analyzedInfo!['uploader'].toString(),
                          style: const TextStyle(color: AppColors.muted, fontSize: 11)),
                      ],
                      const SizedBox(height: 7),
                      Text(
                        '${(analyzedInfo!['formats'] as List? ?? const []).length} available formats detected',
                        style: const TextStyle(color: AppColors.bluePale, fontSize: 11, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                const SizedBox(height: 10),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline_rounded, color: AppColors.blueLight, size: 16),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Analyze a supported media link to retrieve its title and available formats before downloading.',
                        style: TextStyle(color: AppColors.muted, fontSize: 11, height: 1.45),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 17),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'DOWNLOAD TYPE',
                style: TextStyle(
                  color: AppColors.bluePale,
                  fontSize: 10,
                  letterSpacing: 1.25,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'Video',
                    label: Text('Video'),
                    icon: Icon(Icons.videocam_outlined),
                  ),
                  ButtonSegment(
                    value: 'Audio',
                    label: Text('Audio'),
                    icon: Icon(Icons.headphones_rounded),
                  ),
                ],
                selected: {mediaType},
                showSelectedIcon: false,
                onSelectionChanged: (values) =>
                    setState(() => mediaType = values.first),
                style: SegmentedButton.styleFrom(
                  foregroundColor: AppColors.muted,
                  selectedForegroundColor: AppColors.text,
                  selectedBackgroundColor:
                      AppColors.blue.withValues(alpha: .2),
                  side: const BorderSide(color: AppColors.border),
                ),
              ),
              const SizedBox(height: 15),
              Row(children: [
                Expanded(
                  child: _ChoiceField(
                    label: 'Format',
                    value: isVideo ? videoFormat : audioFormat,
                    onTap: () => _showChoice(
                      context,
                      'Format',
                      isVideo
                          ? const ['MP4', 'MKV']
                          : const ['MP3', 'M4A'],
                      (value) => setState(() {
                        if (isVideo) {
                          videoFormat = value;
                        } else {
                          audioFormat = value;
                        }
                      }),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ChoiceField(
                    label: isVideo ? 'Target quality' : 'Audio bitrate',
                    value: isVideo ? videoQuality : audioQuality,
                    onTap: () => _showChoice(
                      context,
                      isVideo ? 'Target quality' : 'Audio bitrate',
                      isVideo
                          ? const [
                              'Best available',
                              '2160p',
                              '1440p',
                              '1080p',
                              '720p',
                              '480p',
                              '360p',
                            ]
                          : const [
                              '320 kbps',
                              '256 kbps',
                              '192 kbps',
                              '128 kbps',
                            ],
                      (value) => setState(() {
                        if (isVideo) {
                          videoQuality = value;
                        } else {
                          audioQuality = value;
                        }
                      }),
                    ),
                  ),
                ),
              ]),
              const SizedBox(height: 13),
              const Row(children: [
                Icon(Icons.data_usage_rounded,
                    color: AppColors.blueLight, size: 17),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Estimated size',
                    style: TextStyle(
                      color: AppColors.muted,
                      fontSize: 12,
                    ),
                  ),
                ),
                Text(
                  'Available after analysis',
                  style: TextStyle(
                    color: AppColors.subtle,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ]),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              Material(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                child: ListTile(
                onTap: () =>
                    setState(() => advancedExpanded = !advancedExpanded),
                leading: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.blue.withValues(alpha: .13),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.tune_rounded,
                    color: AppColors.blueLight,
                    size: 20,
                  ),
                ),
                title: const Text(
                  'Advanced options',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                ),
                subtitle: const Text(
                  'Subtitles, thumbnails, playlist and file naming',
                  style: TextStyle(color: AppColors.muted, fontSize: 11),
                ),
                trailing: Icon(
                  advancedExpanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: AppColors.blueLight,
                ),
              ),
              ),
              if (advancedExpanded) ...[
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _OptionSectionTitle(title: 'SUBTITLES'),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: subtitleOnly,
                        onChanged: (value) =>
                            setState(() => subtitleOnly = value),
                        title: const Text('Subtitles only',
                            style: TextStyle(fontSize: 13)),
                        subtitle: const Text(
                          'Download subtitle files without media',
                          style: TextStyle(color: AppColors.muted, fontSize: 11),
                        ),
                        activeThumbColor: AppColors.blueLight,
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: includeSubtitles,
                        onChanged: (value) =>
                            setState(() => includeSubtitles = value),
                        title: const Text('Include subtitles',
                            style: TextStyle(fontSize: 13)),
                        subtitle: const Text(
                          'Available languages will be detected from the link',
                          style: TextStyle(color: AppColors.muted, fontSize: 11),
                        ),
                        activeThumbColor: AppColors.blueLight,
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Subtitle formats',
                        style: TextStyle(
                          color: AppColors.muted,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Wrap(
                        spacing: 7,
                        children: ['SRT', 'VTT', 'ASS'].map((format) {
                          final selected = selectedSubtitleFormats.contains(format);
                          return FilterChip(
                            label: Text(format),
                            selected: selected,
                            showCheckmark: false,
                            onSelected: (value) => setState(() {
                              if (value) {
                                selectedSubtitleFormats.add(format);
                              } else {
                                selectedSubtitleFormats.remove(format);
                              }
                            }),
                            backgroundColor: AppColors.backgroundDeep,
                            selectedColor: AppColors.blue.withValues(alpha: .18),
                            side: BorderSide(
                              color: selected ? AppColors.blue : AppColors.border,
                            ),
                            labelStyle: TextStyle(
                              color: selected ? AppColors.bluePale : AppColors.muted,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 9),
                      const _LockedChoiceRow(
                        title: 'Subtitle language',
                        value: 'Detected after link analysis',
                      ),
                      const _LockedChoiceRow(
                        title: 'Audio track',
                        value: 'Default track · detected after analysis',
                      ),
                      const SizedBox(height: 15),
                      const _OptionSectionTitle(title: 'VIDEO OPTIONS'),
                      if (isVideo) ...[
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          value: includeThumbnail,
                          onChanged: (value) =>
                              setState(() => includeThumbnail = value),
                          title: const Text('Embed thumbnail as cover',
                              style: TextStyle(fontSize: 13)),
                          activeThumbColor: AppColors.blueLight,
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          value: includeChapters,
                          onChanged: (value) =>
                              setState(() => includeChapters = value),
                          title: const Text('Include chapters',
                              style: TextStyle(fontSize: 13)),
                          activeThumbColor: AppColors.blueLight,
                        ),
                      ] else
                        const Text(
                          'Video-only options are unavailable for audio downloads.',
                          style: TextStyle(color: AppColors.subtle, fontSize: 11),
                        ),
                      const SizedBox(height: 8),
                      const _OptionSectionTitle(title: 'PLAYLIST OPTIONS'),
                      _DisabledOptionRow(
                        title: 'Create playlist subfolder',
                        subtitle: 'Available after playlist detection',
                        value: createPlaylistSubfolder,
                      ),
                      _DisabledOptionRow(
                        title: 'Number playlist items',
                        subtitle: 'Available after playlist detection',
                        value: numberPlaylistItems,
                      ),
                      _DisabledOptionRow(
                        title: 'Create M3U playlist file',
                        subtitle: 'Available after playlist detection',
                        value: createM3u,
                      ),
                      _DisabledOptionRow(
                        title: 'Track playlist for updates',
                        subtitle: 'Available after playlist detection',
                        value: trackPlaylist,
                      ),
                      const SizedBox(height: 8),
                      const _OptionSectionTitle(title: 'FILE NAMING'),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: useCustomName,
                        onChanged: (value) =>
                            setState(() => useCustomName = value),
                        title: const Text('Use custom file name',
                            style: TextStyle(fontSize: 13)),
                        activeThumbColor: AppColors.blueLight,
                      ),
                      if (useCustomName) ...[
                        const SizedBox(height: 5),
                        TextField(
                          controller: customNameController,
                          decoration: const InputDecoration(
                            hintText: 'Enter a custom file or playlist name',
                            prefixIcon: Icon(Icons.drive_file_rename_outline),
                          ),
                        ),
                      ],
                      const SizedBox(height: 10),
                      const Row(children: [
                        Icon(Icons.folder_outlined,
                            color: AppColors.blueLight, size: 18),
                        SizedBox(width: 9),
                        Expanded(
                          child: Text(
                            'Save location',
                            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                          ),
                        ),
                        Text(
                          'Default app folder',
                          style: TextStyle(color: AppColors.muted, fontSize: 11),
                        ),
                      ]),
                      const SizedBox(height: 10),
                      const _LockedChoiceRow(
                        title: 'Change save location',
                        value: 'Android folder picker integration required',
                      ),
                      const SizedBox(height: 8),
                      const _OptionSectionTitle(title: 'EXISTING FILES'),
                      _ChoiceField(
                        label: 'If the file already exists',
                        value: existingFileAction,
                        onTap: () => _showChoice(
                          context,
                          'Existing file behavior',
                          const ['Skip existing files', 'Rename new file', 'Ask me each time'],
                          (value) => setState(() => existingFileAction = value),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.blue.withValues(alpha: .08),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: AppColors.blue.withValues(alpha: .24)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(isDownloading ? Icons.downloading_rounded : Icons.folder_open_rounded,
                  color: AppColors.blueLight, size: 19),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  downloadMessage ?? 'Downloads are saved in the app-specific Downloads/El3Almey folder. Playlist selection and background queue controls are being added next.',
                  style: TextStyle(
                    color: AppColors.bluePale,
                    fontSize: 11,
                    height: 1.45,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: null,
              icon: const Icon(Icons.playlist_add_rounded),
              label: const Text('Add to Queue'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                side: const BorderSide(color: AppColors.border),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: FilledButton.icon(
              onPressed: analyzedInfo == null || isDownloading ? null : startDownload,
              icon: const Icon(Icons.download_rounded),
              label: Text(isDownloading ? 'Downloading...' : 'Download Now'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                backgroundColor: AppColors.blue,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ]),
        if (isDownloading || downloadProgress > 0) ...[
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Expanded(child: Text('Current transfer', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12))),
                Text('${downloadProgress.toStringAsFixed(1)}%', style: const TextStyle(color: AppColors.bluePale, fontWeight: FontWeight.w800, fontSize: 12)),
              ]),
              const SizedBox(height: 9),
              LinearProgressIndicator(value: downloadProgress / 100, minHeight: 6, borderRadius: BorderRadius.circular(8)),
              const SizedBox(height: 10),
              if (activeProcessId != null)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () async {
                      final canceled = await DownloadEngine.cancel(activeProcessId!);
                      if (!mounted) return;
                      if (canceled) setState(() { isDownloading = false; activeProcessId = null; downloadMessage = 'Download canceled.'; });
                    },
                    icon: const Icon(Icons.close_rounded, size: 16),
                    label: const Text('Cancel download'),
                  ),
                ),
            ]),
          ),
        ],
        const SizedBox(height: 25),
        const SectionHeading(
          title: 'Download queue',
          subtitle: 'Track progress, speed, remaining time and task status',
        ),
        const SizedBox(height: 13),
        _FilterChips(
          values: const [
            'All',
            'Downloading',
            'Paused',
            'Queued',
            'Completed',
            'Failed',
          ],
          selected: filter,
          onChanged: (value) => setState(() => filter = value),
        ),
        const SizedBox(height: 24),
        EmptyState(
          icon: Icons.downloading_rounded,
          title: filter == 'All' ? 'Your queue is empty' : 'No ' + filter + ' downloads',
          message:
              'Once the Android engine is connected, your downloads and their controls will appear here.',
        ),
      ],
    );
  }
}


class _LockedChoiceRow extends StatelessWidget {
  const _LockedChoiceRow({required this.title, required this.value});
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: AppColors.muted, fontSize: 12),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(color: AppColors.subtle, fontSize: 10),
            ),
          ),
          const SizedBox(width: 5),
          const Icon(Icons.lock_outline_rounded, color: AppColors.subtle, size: 14),
        ]),
      );
}

class _OptionSectionTitle extends StatelessWidget {
  const _OptionSectionTitle({required this.title});
  final String title;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 5),
        child: Text(
          title,
          style: const TextStyle(
            color: AppColors.bluePale,
            fontSize: 10,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w900,
          ),
        ),
      );
}

class _DisabledOptionRow extends StatelessWidget {
  const _DisabledOptionRow({
    required this.title,
    required this.subtitle,
    required this.value,
  });
  final String title;
  final String subtitle;
  final bool value;
  @override
  Widget build(BuildContext context) => Opacity(
        opacity: .48,
        child: SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: value,
          onChanged: null,
          title: Text(title, style: const TextStyle(fontSize: 12)),
          subtitle: Text(
            subtitle,
            style: const TextStyle(color: AppColors.muted, fontSize: 10),
          ),
        ),
      );
}

class PlaylistsScreen extends StatelessWidget {
  const PlaylistsScreen({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 28), children: const [
    SectionHeading(title: 'Playlist downloads', subtitle: 'Organize and download complete playlists'),
    SizedBox(height: 20),
    EmptyState(icon: Icons.queue_music_rounded, title: 'No playlists added', message: 'Paste a playlist URL in Downloads to see its videos and choose what to download.'),
  ]);
}

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 28), children: [
    const SectionHeading(title: 'Media player', subtitle: 'Play your downloaded videos and audio'),
    const SizedBox(height: 20),
    Container(
      height: 230,
      decoration: BoxDecoration(color: AppColors.backgroundDeep, borderRadius: BorderRadius.circular(22), border: Border.all(color: AppColors.border)),
      child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.play_circle_outline_rounded, color: AppColors.blueLight, size: 68),
        SizedBox(height: 12),
        Text('Ready when you are', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
        SizedBox(height: 5),
        Text('Your media library is currently empty.', style: TextStyle(color: AppColors.muted, fontSize: 12)),
      ]),
    ),
    const SizedBox(height: 18),
    const EmptyState(icon: Icons.video_library_outlined, title: 'No media available', message: 'Completed downloads will be listed here for playback.'),
  ]);
}

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}
class _HistoryScreenState extends State<HistoryScreen> {
  String filter = 'Completed';
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 28), children: [
    const SectionHeading(title: 'Download history', subtitle: 'Review your completed and failed tasks'),
    const SizedBox(height: 18),
    _FilterChips(values: const ['Completed', 'Failed'], selected: filter, onChanged: (v) => setState(() => filter = v)),
    const SizedBox(height: 34),
    EmptyState(icon: Icons.history_rounded, title: 'No $filter history', message: 'Your download records will appear here when you start downloading.'),
  ]);
}

class _FilterChips extends StatelessWidget {
  const _FilterChips({required this.values, required this.selected, required this.onChanged});
  final List<String> values;
  final String selected;
  final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context) => SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: values.map((value) {
    final active = value == selected;
    return Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(
      label: Text(value),
      selected: active,
      onSelected: (_) => onChanged(value),
      showCheckmark: false,
      backgroundColor: AppColors.surface,
      selectedColor: AppColors.blue.withValues(alpha: .2),
      side: BorderSide(color: active ? AppColors.blue : AppColors.border),
      labelStyle: TextStyle(color: active ? AppColors.bluePale : AppColors.muted, fontWeight: FontWeight.w700, fontSize: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
  }).toList()));
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, required this.message});
  final IconData icon;
  final String title;
  final String message;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 27),
    decoration: BoxDecoration(color: AppColors.surface.withValues(alpha: .65), borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.border)),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 66, height: 66, decoration: BoxDecoration(color: AppColors.blue.withValues(alpha: .13), shape: BoxShape.circle, border: Border.all(color: AppColors.blue.withValues(alpha: .22))),
        child: Icon(icon, color: AppColors.blueLight, size: 30)),
      const SizedBox(height: 15),
      Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
      const SizedBox(height: 7),
      Text(message, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted, fontSize: 12, height: 1.5)),
    ]),
  );
}

class AdvancedOptionsSheet extends StatelessWidget {
  const AdvancedOptionsSheet({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(child: Padding(
    padding: const EdgeInsets.fromLTRB(22, 8, 22, 28),
    child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: const [
      Text('Advanced options', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
      SizedBox(height: 5),
      Text('Fine-tune your download preferences.', style: TextStyle(color: AppColors.muted, fontSize: 12)),
      SizedBox(height: 17),
      SettingsRow(icon: Icons.subtitles_outlined, title: 'Subtitles', subtitle: 'Subtitle selection will be connected to the download engine.'),
      SettingsRow(icon: Icons.playlist_play_rounded, title: 'Playlist options', subtitle: 'Choose playlist items when playlist support is connected.'),
      SettingsRow(icon: Icons.high_quality_outlined, title: 'Video quality', subtitle: 'Quality choices are available in Downloads.'),
    ]),
  ));
}

class SettingsSheet extends StatelessWidget {
  const SettingsSheet({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(child: Padding(
    padding: const EdgeInsets.fromLTRB(22, 8, 22, 30),
    child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: const [
      Text('Settings', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
      SizedBox(height: 5),
      Text('Customize your download experience.', style: TextStyle(color: AppColors.muted, fontSize: 12)),
      SizedBox(height: 18),
      SettingsRow(icon: Icons.palette_outlined, title: 'Appearance', subtitle: 'Dark navy theme · El3Almey blue'),
      SettingsRow(icon: Icons.folder_outlined, title: 'Storage', subtitle: 'Download location and file management'),
      SettingsRow(icon: Icons.notifications_none_rounded, title: 'Notifications', subtitle: 'Download alerts and completion status'),
      SettingsRow(icon: Icons.backup_outlined, title: 'Backup', subtitle: 'Backup and restore app settings'),
      SettingsRow(icon: Icons.info_outline_rounded, title: 'About', subtitle: 'El3Almey Download Manager · Mobile'),
    ]),
  ));
}

class SettingsRow extends StatelessWidget {
  const SettingsRow({super.key, required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 9),
    child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
      Container(width: 42, height: 42, decoration: BoxDecoration(color: AppColors.blue.withValues(alpha: .13), borderRadius: BorderRadius.circular(13), border: Border.all(color: AppColors.blue.withValues(alpha: .18))), child: Icon(icon, color: AppColors.blueLight, size: 21)),
      const SizedBox(width: 13),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
        const SizedBox(height: 4),
        Text(subtitle, style: const TextStyle(color: AppColors.muted, fontSize: 11, height: 1.35)),
      ])),
      const Icon(Icons.chevron_right_rounded, color: AppColors.subtle, size: 20),
    ]),
  );
}
