import 'package:flutter/material.dart';

class EventCardTheme extends ThemeExtension<EventCardTheme> {
  const EventCardTheme({
    required this.radius,
    required this.height,
    required this.overlay,
  });

  final BorderRadius radius;
  final double height;
  final Gradient Function(Color accent, bool isDark) overlay;

  @override
  EventCardTheme copyWith({
    BorderRadius? radius,
    double? height,
    Gradient Function(Color accent, bool isDark)? overlay,
  }) {
    return EventCardTheme(
      radius: radius ?? this.radius,
      height: height ?? this.height,
      overlay: overlay ?? this.overlay,
    );
  }

  @override
  EventCardTheme lerp(ThemeExtension<EventCardTheme>? other, double t) {
    if (other is! EventCardTheme) return this;
    return EventCardTheme(
      radius: BorderRadius.lerp(radius, other.radius, t) ?? radius,
      height: height + (other.height - height) * t,
      overlay: t < 0.5 ? overlay : other.overlay,
    );
  }
}