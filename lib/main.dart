import 'package:flutter/material.dart';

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

class _AppSplashScreenState extends State<AppSplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _scale = Tween<double>(begin: .82, end: 1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _controller.forward();
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(PageRouteBuilder(
        pageBuilder: (_, __, ___) => const MainShell(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 350),
      ));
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
          colors: [Color(0xFF123F78), AppColors.background, AppColors.backgroundDeep],
          stops: [0, .55, 1],
        ),
      ),
      child: SafeArea(child: FadeTransition(
        opacity: _fade,
        child: ScaleTransition(scale: _scale, child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Spacer(),
            AppLogo(size: 142, glow: true),
            SizedBox(height: 28),
            Text('El3Almey', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: .3)),
            SizedBox(height: 6),
            Text('DOWNLOAD MANAGER', style: TextStyle(fontSize: 12, color: AppColors.bluePale, fontWeight: FontWeight.w700, letterSpacing: 3)),
            Spacer(),
            Text('Download Faster. Enjoy More.', style: TextStyle(color: AppColors.muted, fontSize: 13)),
            SizedBox(height: 24),
            SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2.3, color: AppColors.blueLight)),
            SizedBox(height: 12),
            Text('Initializing...', style: TextStyle(color: AppColors.subtle, fontSize: 12)),
            SizedBox(height: 34),
          ],
        )),
      )),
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
      const DashboardScreen(),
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

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final urlController = TextEditingController();
  String type = 'Video';
  String format = 'MP4';
  String quality = '1080p';

  @override
  void dispose() {
    urlController.dispose();
    super.dispose();
  }

  void startDownload() {
    final uri = Uri.tryParse(urlController.text.trim());
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter a valid video or playlist URL.')));
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text('The interface is ready. The Android download engine is not connected yet.'),
      duration: Duration(seconds: 4),
    ));
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
    children: [
      Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 18, 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF174D8C), AppColors.surface, AppColors.surface]),
          border: Border.all(color: AppColors.blue.withValues(alpha: .28)),
        ),
        child: Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
            Text('WELCOME BACK', style: TextStyle(color: AppColors.bluePale, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.8)),
            SizedBox(height: 8),
            Text('Your downloads,\\none place.', style: TextStyle(fontSize: 23, height: 1.18, fontWeight: FontWeight.w900)),
            SizedBox(height: 8),
            Text('Manage video and audio with ease.', style: TextStyle(color: AppColors.muted, fontSize: 11)),
          ])),
          const SizedBox(width: 8),
          Container(width: 76, height: 76, decoration: BoxDecoration(color: AppColors.blue.withValues(alpha: .16), shape: BoxShape.circle, border: Border.all(color: AppColors.blueLight.withValues(alpha: .35))),
            child: const Icon(Icons.cloud_download_rounded, color: AppColors.blueLight, size: 39)),
        ]),
      ),
      const SizedBox(height: 22),
      const SectionHeading(title: 'Your activity', subtitle: 'A quick look at your download library'),
      const SizedBox(height: 12),
      const Row(children: [
        Expanded(child: StatCard(title: 'Total', value: '0', icon: Icons.video_library_outlined, color: AppColors.blueLight)),
        SizedBox(width: 10),
        Expanded(child: StatCard(title: 'Active', value: '0', icon: Icons.downloading_rounded, color: AppColors.orange)),
      ]),
      const SizedBox(height: 10),
      const Row(children: [
        Expanded(child: StatCard(title: 'Completed', value: '0', icon: Icons.check_circle_outline_rounded, color: AppColors.green)),
        SizedBox(width: 10),
        Expanded(child: StatCard(title: 'Failed', value: '0', icon: Icons.error_outline_rounded, color: AppColors.red)),
      ]),
      const SizedBox(height: 23),
      const SectionHeading(title: 'Quick Download', subtitle: 'Paste a link and prepare your download'),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.border)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          TextField(controller: urlController, keyboardType: TextInputType.url, decoration: const InputDecoration(hintText: 'Paste video or playlist URL', prefixIcon: Icon(Icons.link_rounded))),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(child: TypeButton(title: 'Video', icon: Icons.videocam_outlined, selected: type == 'Video', onTap: () => setState(() => type = 'Video'))),
            const SizedBox(width: 10),
            Expanded(child: TypeButton(title: 'Audio', icon: Icons.headphones_rounded, selected: type == 'Audio', onTap: () => setState(() => type = 'Audio'))),
          ]),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: _ChoiceField(label: 'Format', value: format, onTap: () => _showChoice(context, 'Format', ['MP4', 'MKV', 'WEBM', 'MP3', 'M4A'], (v) => setState(() => format = v)))),
            const SizedBox(width: 10),
            Expanded(child: _ChoiceField(label: 'Quality', value: quality, onTap: () => _showChoice(context, 'Quality', ['Best', '2160p', '1440p', '1080p', '720p', '480p'], (v) => setState(() => quality = v)))),
          ]),
          const SizedBox(height: 12),
          Align(alignment: Alignment.centerRight, child: TextButton.icon(
            onPressed: () => showModalBottomSheet<void>(context: context, backgroundColor: AppColors.surface, showDragHandle: true, builder: (_) => const AdvancedOptionsSheet()),
            icon: const Icon(Icons.tune_rounded, size: 17), label: const Text('Advanced options'),
          )),
          SizedBox(width: double.infinity, height: 52, child: FilledButton.icon(
            onPressed: startDownload,
            icon: const Icon(Icons.download_rounded),
            label: const Text('Start Download', style: TextStyle(fontWeight: FontWeight.w800)),
            style: FilledButton.styleFrom(backgroundColor: AppColors.blue, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
          )),
        ]),
      ),
      const SizedBox(height: 22),
      const SectionHeading(title: 'Device overview', subtitle: 'Live information will appear when the engine is connected'),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.border)),
        child: const Column(children: [
          _InfoLine(icon: Icons.speed_rounded, title: 'Download speed', value: 'Not connected'),
          Padding(padding: EdgeInsets.symmetric(vertical: 13), child: Divider()),
          _InfoLine(icon: Icons.storage_rounded, title: 'Storage used', value: 'Not available'),
        ]),
      ),
      const SizedBox(height: 22),
      const SectionHeading(title: 'Recent downloads', subtitle: 'Your latest activity'),
      const SizedBox(height: 12),
      const EmptyState(icon: Icons.download_for_offline_outlined, title: 'Nothing here yet', message: 'Your downloaded videos and audio will appear here.'),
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
  String filter = 'All';
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 28), children: [
    const SectionHeading(title: 'Download queue', subtitle: 'Monitor and manage your downloads'),
    const SizedBox(height: 18),
    _FilterChips(values: const ['All', 'Active', 'Completed', 'Failed'], selected: filter, onChanged: (v) => setState(() => filter = v)),
    const SizedBox(height: 34),
    EmptyState(icon: Icons.downloading_rounded, title: filter == 'All' ? 'Your queue is empty' : 'No $filter downloads', message: 'Downloads you add will appear here with progress and playback controls.'),
  ]);
}

class PlaylistsScreen extends StatelessWidget {
  const PlaylistsScreen({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 28), children: const [
    SectionHeading(title: 'Playlist downloads', subtitle: 'Organize and download complete playlists'),
    SizedBox(height: 20),
    EmptyState(icon: Icons.queue_music_rounded, title: 'No playlists added', message: 'Paste a playlist URL in Quick Download to see its videos and choose what to download.'),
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
      SettingsRow(icon: Icons.high_quality_outlined, title: 'Video quality', subtitle: 'Quality choices are available in Quick Download.'),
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
