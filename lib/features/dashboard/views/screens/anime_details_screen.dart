import 'dart:async';
import 'dart:ui';

import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toastification/toastification.dart';

class AnimeDetailScreen extends StatefulWidget {
  const AnimeDetailScreen({required this.media, super.key});
  final TraceMoeResultDto media;

  @override
  State<AnimeDetailScreen> createState() => _AnimeDetailScreenState();
}

class _AnimeDetailScreenState extends State<AnimeDetailScreen> {
  @override
  void initState() {
    unawaited(
      context.read<FetchAnimeByIdCubit>().fetchAnimeById(
        widget.media.anilist.id,
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          l10n.search,
          style: TextStyle(
            color: context.isDarkMode ? Colors.black87 : Colors.white70,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: context.isDarkMode ? Colors.black87 : Colors.white70,
          ),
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
                  l10n.unknownTitle;
              final description =
                  media.description?.parseDesc() ?? l10n.noDescriptionAvailable;
              final status = media.status ?? l10n.unknownStatus;
              final characters = media.characters?.edges ?? [];
              final creators = media.staff?.edges ?? [];

              return SingleChildScrollView(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: InternetImage(
                        imageUrl: characters.first.node.image.medium,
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
                              imageUrl: characters.first.node.image.medium,
                            ),
                          ).fancyEntrance(),
                          const SizedBox(height: 16),
                          Center(
                            child: Text(
                              title,
                              style: TextStyle(
                                color: context.isDarkMode
                                    ? Colors.black
                                    : AppColors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ).fancyEntrance(index: 1),
                          const SizedBox(height: 8),
                          Center(
                            child: Text(
                              '$status • '
                              '${media.staff?.edges.first.node.name.full ?? ''
                                      ''}',
                              style: TextStyle(
                                color: context.isDarkMode
                                    ? Colors.black87
                                    : Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ).fancyEntrance(index: 2),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFF47521),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 12,
                                  ),
                                ),
                                icon: Icon(
                                  Icons.play_circle_fill_rounded,
                                  color: context.isDarkMode
                                      ? Colors.black
                                      : Colors.white,
                                ),
                                label: Text(
                                  l10n.watchNow,
                                  style: TextStyle(
                                    color: context.isDarkMode
                                        ? Colors.black
                                        : Colors.white,
                                  ),
                                ),
                                onPressed: () async =>
                                    CommonHelper.launchInBrowser(
                                      '${AppLinks.crunchyRollWatch}q='
                                      '${Uri.encodeComponent(title)}',
                                    ),
                              ),
                              const SizedBox(width: 12),
                              BlocConsumer<SaveAnimeCubit, SaveAnimeState>(
                                listener: (context, state) {
                                  state.mapOrNull(
                                    error: (result) =>
                                        NotificationHelper.showToast(
                                          context,
                                          message: result.error,
                                        ),
                                    loaded: (result) {
                                      if (result.isSaved) {
                                        NotificationHelper.showToast(
                                          context,
                                          message: l10n.animeAddedToBookmarks,
                                          type: ToastificationType.info,
                                        );
                                      } else {
                                        NotificationHelper.showToast(
                                          context,
                                          message: l10n.animeCouldNotBeAdded,
                                        );
                                      }
                                    },
                                  );
                                },
                                builder: (context, state) {
                                  return ButtonIcon(
                                    icon: state.maybeWhen(
                                      loading: () => Icons.sync_rounded,
                                      orElse: () =>
                                          Icons.bookmark_border_rounded,
                                    ),
                                    onPressed: state.maybeWhen(
                                      loading: () => null,
                                      orElse: () => () async {
                                        await context
                                            .read<SaveAnimeCubit>()
                                            .saveAnime(
                                              media: widget.media,
                                              image: characters
                                                  .first
                                                  .node
                                                  .image
                                                  .medium,
                                            );
                                      },
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(width: 8),
                              ButtonIcon(
                                icon: Icons.send_rounded,
                                onPressed: () async {
                                  return CommonHelper.launchInBrowser(
                                    '${AppLinks.anilistTrack}/${widget.media.anilist.id}',
                                  );
                                },
                              ),
                              const SizedBox(width: 8),
                              ButtonIcon(
                                icon: Icons.share_rounded,
                                onPressed: () async => CommonHelper.shareUrl(
                                  context,
                                  url:
                                      '${AppLinks.anilistTrack}/${widget.media.anilist.id}',
                                ),
                              ),
                            ],
                          ).fancyEntrance(index: 3),
                          const SizedBox(height: 20),
                          Text(
                            description,
                            style: TextStyle(
                              color: context.isDarkMode
                                  ? Colors.black87
                                  : Colors.white70,
                              height: 1.5,
                            ),
                          ).fancyEntrance(index: 4),
                          const SizedBox(height: 24),
                          if (characters.isNotEmpty) ...[
                            Text(
                              l10n.characters,
                              style: GoogleFonts.poppins(
                                color: context.isDarkMode
                                    ? Colors.black
                                    : Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ).fancyEntrance(index: 5),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 110,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: characters.length,
                                itemBuilder: (context, index) {
                                  final character = characters[index].node;
                                  return CharacterCard(
                                    image: character.image.medium,
                                    name: character.name.full,
                                  );
                                },
                              ),
                            ).fancyEntrance(index: 6),
                          ],

                          if (creators.isNotEmpty) ...[
                            Text(
                              l10n.creators,
                              style: GoogleFonts.poppins(
                                color: context.isDarkMode
                                    ? Colors.black
                                    : Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ).fancyEntrance(index: 7),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 110,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: creators.length,
                                itemBuilder: (context, index) {
                                  final creator = creators[index].node;
                                  return CharacterCard(
                                    image: creator.image.medium,
                                    name: creator.name.full,
                                  );
                                },
                              ),
                            ).fancyEntrance(index: 8),
                          ],
                          const SizedBox(height: 24),
                          Text(
                            l10n.episode,
                            style: GoogleFonts.poppins(
                              color: context.isDarkMode
                                  ? Colors.black
                                  : Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ).fancyEntrance(index: 9),
                          const SizedBox(height: 12),
                          EpisodeCard(
                            media: widget.media,
                          ).fancyEntrance(index: 10),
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
}
