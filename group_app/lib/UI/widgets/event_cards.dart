import 'package:flutter/material.dart';
import 'package:group_app/model/objects/event_obj.dart';
    import 'package:group_app/model/support/util/event_Enum.dart';

    class EventCards extends StatelessWidget {
      const EventCards({
        super.key,
        required this.event,
        this.onTap,
        this.trailing,
        this.height = 170,
      });

      final EventObj event;
      final VoidCallback? onTap;
      final String? trailing;
      final double height;

      @override
      Widget build(BuildContext context) {
        final categoryEnum = EventEnum.values.byName(event.category);
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final participantsCount = event.participants?.length ?? 0;
        final trailingText =
            trailing ??
            (event.maxParticipants != null
                ? '$participantsCount/${event.maxParticipants}'
                : null);

        return SizedBox(
          height: height,
          child: Card(
            clipBehavior: Clip.antiAlias,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: InkWell(
              onTap: onTap,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    categoryEnum.assetPath,
                    fit: BoxFit.cover,
                    semanticLabel: categoryEnum.localizedLabel(context),
                    errorBuilder: (_, _, _) =>
                        const Center(child: Icon(Icons.broken_image)),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: isDark ? 0.35 : 0.2),
                          categoryEnum.accentColor.withValues(alpha: 0.75),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Chip(
                                visualDensity: VisualDensity.compact,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                label: Text(
                                  categoryEnum.localizedLabel(context),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                backgroundColor: Colors.black54,
                                labelStyle: const TextStyle(color: Colors.white, fontSize: 12),
                                side: BorderSide.none,
                              ),
                            ),
                            if (trailingText != null) ...[
                              const SizedBox(width: 8),
                              Text(
                                trailingText,
                                maxLines: 1,
                                softWrap: false,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ],
                        ),
                        const Spacer(),
                        Text(
                          event.title.isEmpty ? 'Titolo evento' : event.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (event.description != null &&
                            event.description!.trim().isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            event.description!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white70),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    }
