import 'package:flutter/material.dart';

class SafeImage extends StatelessWidget {
  const SafeImage({
    super.key,
    required this.source,
    this.fit = BoxFit.cover,
    this.fallback,
    this.borderRadius,
  });

  final String? source;
  final BoxFit fit;
  final Widget? fallback;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final normalizedSource = source?.trim();
    final fallbackWidget =
        fallback ??
        const Icon(Icons.image_not_supported_outlined, color: Colors.grey);

    Widget image;
    if (normalizedSource == null || normalizedSource.isEmpty) {
      image = fallbackWidget;
    } else if (_isNetworkImage(normalizedSource)) {
      image = Image.network(
        normalizedSource,
        fit: fit,
        errorBuilder: (_, _, _) => fallbackWidget,
      );
    } else {
      image = Image.asset(
        normalizedSource,
        fit: fit,
        errorBuilder: (_, _, _) => fallbackWidget,
      );
    }

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: image,
    );
  }

  bool _isNetworkImage(String source) =>
      source.startsWith('http://') || source.startsWith('https://');
}

class SafeAvatar extends StatelessWidget {
  const SafeAvatar({
    super.key,
    required this.name,
    this.imageSource,
    this.radius = 24,
    this.backgroundColor = const Color(0xFFA8D8CC),
  });

  final String name;
  final String? imageSource;
  final double radius;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final initial = name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();

    return ClipOval(
      child: SizedBox.square(
        dimension: radius * 2,
        child: ColoredBox(
          color: backgroundColor,
          child: SafeImage(
            source: imageSource,
            fallback: Center(
              child: Text(
                initial,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: radius * 0.7,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
