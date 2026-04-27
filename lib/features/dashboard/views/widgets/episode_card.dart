import 'dart:async';
import 'dart:ui';

import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/material.dart';

class EpisodeCard extends StatefulWidget {
  const EpisodeCard({required this.media, super.key});

  final TraceMoeResultDto media;

  @override
  State<EpisodeCard> createState() => _EpisodeCardState();
}

class _EpisodeCardState extends State<EpisodeCard> {
  void _showVideoOverlay(
    BuildContext context,
  ) {
    unawaited(
      showGeneralDialog(
        context: context,
        barrierDismissible: true,
        barrierLabel: MaterialLocalizations.of(context).dialogLabel,
        barrierColor: Colors.black.withValues(alpha: 0.2),
        pageBuilder: (_, _, _) => BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
          child: StartAnimeVideo(video: widget.media.video),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GestureDetector(
      onTap: () => _showVideoOverlay(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: context.isDarkMode
              ? Colors.black.withValues(alpha: 0.1)
              : Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.customIndigo,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${widget.media.episode?.value}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: context.isDarkMode ? Colors.black : Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                '${l10n.from} ${widget.media.from.toMmSs()} min → '
                '${widget.media.to.toMmSs()} min',
                style: TextStyle(
                  color: context.isDarkMode ? Colors.black87 : Colors.white70,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
