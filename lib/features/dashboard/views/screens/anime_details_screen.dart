import 'dart:ui';

import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class AnimeDetailScreen extends StatefulWidget {
  const AnimeDetailScreen({required this.media, super.key});
  final TraceMoeResultDto media;

  @override
  State<AnimeDetailScreen> createState() => _AnimeDetailScreenState();
}

class _AnimeDetailScreenState extends State<AnimeDetailScreen> {
  void _showVideoOverlay(
    BuildContext context,
  ) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).dialogLabel,
      barrierColor: Colors.black.withValues(alpha: 0.2),
      pageBuilder: (_, _, _) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
        child: StartAnimeVideo(video: widget.media.video),
      ),
    );
  }

  @override
  void initState() {
    context.read<FetchAnimeByIdCubit>().fetchAnimeById(widget.media.anilist.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Search', style: TextStyle(color: Colors.white70)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white70),
          onPressed: () => GoRouter.of(context).pop(),
        ),
      ),
      body: BlocBuilder<FetchAnimeByIdCubit, FetchAnimeByIdState>(
        builder: (context, state) {
          return state.maybeWhen(
            orElse: SizedBox.shrink,
            error: (result) => Stack(
              children: [
                Positioned.fill(
                  child: InternetImage(
                    imageUrl: widget.media.image,
                  ),
                ),
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
                    child: Container(
                      color: AppColors.customIndigo.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                Center(
                  child: AnimeErrorState(
                    message: result,
                    onRetry: () async =>
                        context.read<FetchAnimeByIdCubit>().fetchAnimeById(
                          widget.media.anilist.id,
                        ),
                  ),
                ),
              ],
            ),
            loading: () => Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  child: InternetImage(
                    imageUrl: widget.media.image,
                  ),
                ),
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
                    child: Container(
                      color: AppColors.customIndigo.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                const SingleChildScrollView(child: AnimeDetailsSkeleton()),
              ],
            ),
            loaded: (result) {
              final media = result.media;
              final title =
                  media.title.english ??
                  media.title.romaji ??
                  media.title.native ??
                  'Unknown Title';
              final description = _parseDescription(
                media.description ?? 'No description available.',
              );
              final status = media.status ?? 'Unknown';
              final characters = media.characters?.edges ?? [];

              return SingleChildScrollView(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: InternetImage(
                        imageUrl: widget.media.image,
                      ),
                    ),
                    Positioned.fill(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
                        child: Container(
                          color: AppColors.customIndigo.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                    SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 120, 16, 32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: InternetImage(
                              size: 140,
                              borderRadius: 30,
                              imageUrl: widget.media.image,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: Text(
                              title,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Center(
                            child: Text(
                              '$status • '
                              '${media.staff?.edges.first.node.name.full ?? ''
                                      ''}',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFFF6E6E),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 12,
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.menu_book_rounded,
                                  color: Colors.white,
                                ),
                                label: const Text(
                                  'Read Now',
                                  style: TextStyle(color: Colors.white),
                                ),
                                onPressed: () {},
                              ),
                              const SizedBox(width: 12),
                              _iconButton(Icons.bookmark_border_rounded),
                              const SizedBox(width: 8),
                              _iconButton(Icons.send_rounded),
                              const SizedBox(width: 8),
                              _iconButton(Icons.share_rounded),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Text(
                            description,
                            style: const TextStyle(
                              color: Colors.white70,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 24),
                          if (characters.isNotEmpty) ...[
                            Text(
                              'Main Cast',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 110,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: characters.length,
                                itemBuilder: (context, index) {
                                  final character = characters[index].node;
                                  return _characterCard(character);
                                },
                              ),
                            ),
                          ],
                          const SizedBox(height: 24),
                          Text(
                            'Episode',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _episodeCard(
                            episode: widget.media.episode!,
                            from: widget.media.from,
                            to: widget.media.to,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _episodeCard({
    required StringOrInt episode,
    required double from,
    required double to,
  }) {
    return GestureDetector(
      onTap: () => _showVideoOverlay(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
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
                '${episode.value}',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                'From ${from.toMmSs()} min → ${to.toMmSs()} min',
                style: const TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _characterCard(CharacterNodeDto character) => Container(
    width: 80,
    margin: const EdgeInsets.only(right: 12),
    child: Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: InternetImage(
            imageUrl: character.image.medium,
            size: 65,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          character.name.full,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    ),
  );

  Widget _iconButton(IconData icon) => Container(
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(12),
    ),
    child: IconButton(
      onPressed: () {},
      icon: Icon(icon, color: Colors.white),
    ),
  );

  String _parseDescription(String htmlText) {
    return htmlText
        .replaceAll(RegExp('<[^>]*>'), '')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&quot;', '"')
        .trim();
  }
}
