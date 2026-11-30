import 'dart:ui';

import 'package:material_ui/material_ui.dart';

class AppNavigation extends StatelessWidget {
  const AppNavigation({
    super.key,
    required this.index,
    required this.onChanged,
  });

  final int index;
  final ValueChanged<int> onChanged;

  static const _items = [
    (Icons.video_camera_back_rounded, 'Movies'),
    (Icons.local_activity, 'Tickets'),
    (Icons.person, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 25,
      left: 50,
      right: 50,
      child: SafeArea(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(35),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              height: 70,
              color: Colors.white.withValues(alpha: .35),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (var i = 0; i < _items.length; i++)
                    IconButton(
                      tooltip: _items[i].$2,
                      onPressed: () => onChanged(i),
                      icon: Icon(_items[i].$1, color: i == index ? Colors.yellow : Colors.white),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
