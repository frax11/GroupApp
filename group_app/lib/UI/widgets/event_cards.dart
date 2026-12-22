import 'package:flutter/material.dart';
import 'package:group_app/model/support/util/event_Enum.dart';

class EventCards extends StatelessWidget {
  const EventCards({super.key, required this.event});

  final EventEnum event;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            event.assetPath,
            fit: BoxFit.cover,
            semanticLabel: event.localizedLabel(context),
            errorBuilder: (context, error, stackTrace) {
              debugPrint('Errore asset [${event.assetPath}]: $error');
              return Icon(Icons.broken_image);
            },
          ),
        ],
      ),
    );
  }
}
