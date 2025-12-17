import 'package:flutter/material.dart';
import '../../../core/resources/colors_manager.dart';
import '../../../core/resources/assets_manager.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  int selectedTabIndex = 0;
  int? playingRadioIndex;
  bool isPlaying = false;

  final List<RadioStation> radioStations = [
    RadioStation(name: "Radio Ibrahim Al-Akdar"),
    RadioStation(name: "Radio Al-Qaria Yassen"),
    RadioStation(name: "Radio Ahmed Al-trabulsi"),
    RadioStation(name: "Radio Addokali Mohammad Alalim"),
  ];

  final List<RadioStation> reciters = [
    RadioStation(name: "Ibrahim Al-Akdar"),
    RadioStation(name: "Akram Alalaqmi"),
    RadioStation(name: "Majed Al-Enezi"),
    RadioStation(name: "Malik shaibat Alhamed"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: SafeArea(
        child: Column(
        children: [
          // Header with Islami logo
          Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                // Islami logo
                SizedBox(
                  height: 120,
                  child: Center(
                    child: Image.asset(
                      ImageAssets.islamiLogo,
                      height: 100,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Radio/Reciters tabs
                Container(
                  decoration: BoxDecoration(
                    color: ColorsManager.gold,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() {
                            selectedTabIndex = 0;
                            playingRadioIndex = null;
                            isPlaying = false;
                          }),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: selectedTabIndex == 0 ? ColorsManager.gold : Colors.transparent,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Text(
                              'Radio',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: selectedTabIndex == 0 ? ColorsManager.black : Colors.grey[600],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() {
                            selectedTabIndex = 1;
                            playingRadioIndex = null;
                            isPlaying = false;
                          }),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: selectedTabIndex == 1 ? ColorsManager.gold : Colors.transparent,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Text(
                              'Reciters',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: selectedTabIndex == 1 ? ColorsManager.black : Colors.grey[600],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Radio stations or Reciters list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: selectedTabIndex == 0 ? radioStations.length : reciters.length,
              itemBuilder: (context, index) {
                final currentList = selectedTabIndex == 0 ? radioStations : reciters;
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: ColorsManager.gold,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentList[index].name,
                        style: const TextStyle(
                          color: ColorsManager.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Audio visualizer and controls
                      SizedBox(
                        height: 60,
                        child: Stack(
                          children: [
                            // Mosque silhouette background
                            Positioned.fill(
                              child: CustomPaint(
                                painter: MiniMosquePainter(),
                              ),
                            ),
                            // Audio wave visualization
                            if (playingRadioIndex == index && isPlaying)
                              Positioned.fill(
                                child: CustomPaint(
                                  painter: AudioWavePainter(isPlaying: true),
                                ),
                              )
                            else
                              Positioned.fill(
                                child: CustomPaint(
                                  painter: AudioWavePainter(isPlaying: false),
                                ),
                              ),
                            // Control buttons - centered and close together
                            Positioned(
                              left: 0,
                              right: 0,
                              top: 15,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  GestureDetector(
                                    onTap: () => _togglePlayPause(index),
                                    child: Container(
                                      width: 35,
                                      height: 35,
                                      decoration: const BoxDecoration(
                                        color: ColorsManager.black,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        (playingRadioIndex == index && isPlaying) 
                                            ? Icons.pause 
                                            : Icons.play_arrow,
                                        color: ColorsManager.gold,
                                        size: 22,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Container(
                                    width: 35,
                                    height: 35,
                                    decoration: const BoxDecoration(
                                      color: ColorsManager.black,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.volume_up,
                                      color: ColorsManager.gold,
                                      size: 22,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          // Bottom control bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: ColorsManager.gold,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),

          ),
        ],
        ),
      ),
    );
  }

  void _togglePlayPause(int index) {
    setState(() {
      if (playingRadioIndex == index && isPlaying) {
        isPlaying = false;
      } else {
        playingRadioIndex = index;
        isPlaying = true;
      }
    });
  }
}

class RadioStation {
  final String name;
  
  RadioStation({required this.name});
}



class MiniMosquePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black26
      ..style = PaintingStyle.fill;

    final path = Path();
    
    // Simple mosque silhouette for cards
    final baseY = size.height * 0.9;
    
    // Buildings
    for (int i = 0; i < 5; i++) {
      final x = (size.width / 6) * (i + 0.5);
      final height = 15.0 + (i % 3) * 5.0;
      path.addRect(Rect.fromLTWH(x, baseY - height, 8.0, height));
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class AudioWavePainter extends CustomPainter {
  final bool isPlaying;
  
  AudioWavePainter({required this.isPlaying});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isPlaying ? ColorsManager.gold.withValues(alpha: 0.6) : Colors.grey[400]!
      ..style = PaintingStyle.fill;

    // Draw audio wave bars
    final barWidth = 3.0;
    final barSpacing = 2.0;
    final totalBars = (size.width / (barWidth + barSpacing)).floor();
    
    for (int i = 0; i < totalBars; i++) {
      final x = i * (barWidth + barSpacing);
      final height = isPlaying 
          ? (10.0 + (i % 4) * 8.0 + (DateTime.now().millisecond % 10).toDouble()) 
          : (8.0 + (i % 3) * 4.0);
      
      canvas.drawRect(
        Rect.fromLTWH(x, size.height - height, barWidth, height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => isPlaying;
}
