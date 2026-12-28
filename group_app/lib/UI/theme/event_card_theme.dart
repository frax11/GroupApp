import 'package:flutter/material.dart';
class EventCardTheme extends ThemeExtension<EventCardTheme> {
  final BorderRadius radius;
  final double height;
  final LinearGradient Function(Color accent, bool isDark) overlay;

  const EventCardTheme({
    required this.radius,
    required this.height,
    required this.overlay,
  });

  @override
  EventCardTheme copyWith({
    BorderRadius? radius,
    double? height,
    LinearGradient Function(Color accent, bool isDark)? overlay,
  }) {
    return EventCardTheme(
      radius: radius ?? this.radius,
      height: height ?? this.height,
      overlay: overlay ?? this.overlay,
    );
  }

  @override
  EventCardTheme lerp(ThemeExtension<EventCardTheme>? other, double t) => this;
}