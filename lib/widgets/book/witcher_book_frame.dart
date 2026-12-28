import 'package:flutter/material.dart';

class WitcherBookFrame extends StatelessWidget {
  final Widget child;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onOpenDandelion;
  final VoidCallback onToggleAudio;
  final bool isAudioEnabled;
  final VoidCallback onToggleFullscreen;
  final bool isFullscreen;
  final VoidCallback onDownloadDossier;

  const WitcherBookFrame({
    super.key,
    required this.child,
    required this.selectedIndex,
    required this.onTabSelected,
    required this.onOpenDandelion,
    required this.onToggleAudio,
    required this.isAudioEnabled,
    required this.onToggleFullscreen,
    required this.isFullscreen,
    required this.onDownloadDossier,
  });

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: const Color(0xff160d08),
    child: SafeArea(child: child),
  );

  Widget indexMenu() {
    const labels = [
      'About',
      'Projects',
      'Skills',
      'Contact',
      'Education',
      'Consult Dandelion',
      'Download resume',
    ];
    return PopupMenuButton<int>(
      tooltip: 'Diary index',
      color: const Color(0xffe4c799),
      position: PopupMenuPosition.over,
      onSelected: (i) {
        if (i < 5) {
          onTabSelected(i);
          return;
        }
        [
          onOpenDandelion,
          onDownloadDossier,
          onToggleAudio,
          onToggleFullscreen,
        ][i - 5]();
      },
      itemBuilder: (_) => [
        for (int i = 0; i < 9; i++)
          PopupMenuItem(
            value: i,
            child: Text(
              i < 7
                  ? labels[i]
                  : i == 7
                  ? (isAudioEnabled ? 'Mute sound' : 'Enable sound')
                  : (isFullscreen ? 'Exit fullscreen' : 'Fullscreen'),
              style: TextStyle(
                fontFamily: 'Caveat',
                fontSize: 22,
                color: i == selectedIndex
                    ? const Color(0xff821f14)
                    : const Color(0xff422710),
              ),
            ),
          ),
      ],
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: Text(
          'Index',
          style: TextStyle(
            decoration: TextDecoration.underline,
            fontFamily: 'Caveat',
            fontSize: 20,
            color: Color(0xff542e19),
          ),
        ),
      ),
    );
  }
}
