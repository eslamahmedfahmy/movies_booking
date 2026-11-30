import 'package:material_ui/material_ui.dart';

/// Network poster with a fallback, so a dead link shows an icon instead of an error.
class PosterImage extends StatelessWidget {
  const PosterImage(
    this.url, {
    super.key,
    this.width,
    this.height,
    this.cacheWidth,
  });

  final String url;
  final double? width;
  final double? height;
  final int? cacheWidth;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      cacheWidth: cacheWidth,
      errorBuilder: (_, __, ___) => const ColoredBox(
        color: Colors.white12,
        child: Center(child: Icon(Icons.movie_outlined, color: Colors.white54, size: 48)),
      ),
    );
  }
}
