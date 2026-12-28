import 'package:flutter/material.dart';
import 'package:group_app/l10n/app_localizations.dart';

enum EventEnum {
  sport('Sport', 'assets/events/sport.jpeg', Color(0xFF2E5A36)),
  study('Studio', 'assets/events/study.jpeg', Color(0xFF7F1D1D)),
  hangout('Uscite', 'assets/events/hangout.jpeg', Color(0xFF5B21B6));

  final String defaultlabel;
  final String assetPath;
  final Color accentColor;

  const EventEnum(this.defaultlabel, this.assetPath, this.accentColor);

  String localizedLabel(BuildContext context) {
    final local = AppLocalizations.of(context);
    switch (this) {
      case EventEnum.sport:
        return local.sport;
      case EventEnum.study:
        return local.study;
      case EventEnum.hangout:
        return local.hangout;
    }
  }

  static EventEnum fromString(String? raw) {
    switch (raw?.trim().toLowerCase()) {
      case 'sport':
        return EventEnum.sport;
      case 'studio':
      case 'study':
        return EventEnum.study;
      case 'uscite':
      case 'hangout':
      case 'svago':
      case 'caffè':
      case 'caffe':
      default:
        return EventEnum.hangout;
    }
  }



  }



