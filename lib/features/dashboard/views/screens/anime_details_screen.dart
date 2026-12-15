import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

class AnimeDetailScreen extends StatefulWidget {
  const new({required this.media, super.key});

  final TraceMoeResultDto media;

  @override
  State<AnimeDetailScreen> createState() => _AnimeDetailScreenState();
}

class _AnimeDetailScreenState extends State<AnimeDetailScreen> {
  @override
  void initState() {
    super.initState();

    unawaited(
      context.read<FetchAnimeByIdCubit>().fetchAnimeById(
        widget.media.anilist.id,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Scaffold(
      body: BlocBuilder<FetchAnimeByIdCubit, FetchAnimeByIdState>(
        builder: (context, state) {
          return state.maybeWhen(
            orElse: SizedBox.shrink,
            loading: () => Stack(
              fit: StackFit.expand,
              children: [
                ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                  child: InternetImage(imageUrl: widget.media.image),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.4),
                          Colors.black.withValues(alpha: 0.2),
                          Colors.black.withValues(alpha: 0.9),
                        ],
                      ),
                    ),
                  ),
                ),
                const SingleChildScrollView(child: AnimeDetailsSkeleton()),
                SafeArea(
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: IconButton.filledTonal(
                        onPressed: () => GoRouter.of(context).pop(),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black.withValues(alpha: 0.35),
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Iconsax.arrow_left_2_copy),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            error: (result) => Stack(
              fit: StackFit.expand,
              children: [
                ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                  child: InternetImage(imageUrl: widget.media.image),
                ),
                Positioned.fill(
                  child: ColoredBox(color: Colors.black.withValues(alpha: 0.7)),
                ),
                SafeArea(
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: IconButton.filledTonal(
                        onPressed: () => GoRouter.of(context).pop(),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black.withValues(alpha: 0.35),
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Iconsax.arrow_left_2_copy),
                      ),
                    ),
                  ),
                ),
                Center(
                  child: AnimeErrorState(
                    message: result,
                    onRetry: () async {
                      await context.read<FetchAnimeByIdCubit>().fetchAnimeById(
                        widget.media.anilist.id,
                      );
                    },
                  ),
                ),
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

              final coverImage = characters.isNotEmpty
                  ? characters.first.node.image.medium
                  : widget.media.image;

              return Stack(
                children: [
                  Positioned.fill(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ImageFiltered(
                          imageFilter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                          child: InternetImage(imageUrl: coverImage),
                        ),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.45),
                                Colors.black.withValues(alpha: 0.15),
                                Colors.black.withValues(alpha: 0.9),
                              ],
                              stops: const [0, 0.4, 1],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 490,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 0,
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  height: 190,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        Colors.black.withValues(alpha: 0.9),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 20,
                                right: 20,
                                bottom: 32,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(14),
                                      child: InternetImage(
                                        size: 125,
                                        imageUrl: coverImage,
                                      ),
                                    ).fancyEntrance(),
                                    const SizedBox(width: 18),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 4,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 5,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: AppColors.customIndigo,
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                status,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              title,
                                              maxLines: 3,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 21,
                                                fontWeight: FontWeight.bold,
                                                height: 1.25,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: theme.scaffoldBackgroundColor,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(28),
                            ),
                          ),
                          padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () async {
                                        await CommonHelper.launchInBrowser(
                                          '${AppLinks.crunchyRollWatch}q='
                                          '${Uri.encodeComponent(title)}',
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(
                                          0xFFF47521,
                                        ),
                                        foregroundColor: Colors.white,
                                        elevation: 0,
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 15,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),
                                      icon: const Icon(
                                        Iconsax.play_circle_copy,
                                        size: 20,
                                      ),
                                      label: Text(
                                        l10n.watchNow,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  BlocConsumer<SaveAnimeCubit, SaveAnimeState>(
                                    listener: (context, state) {
                                      state.mapOrNull(
                                        error: (result) =>
                                            NotificationHelper.showToast(
                                              context,
                                              message: result.error,
                                            ),
                                        loaded: (result) {
                                          NotificationHelper.showToast(
                                            context,
                                            message: result.isSaved
                                                ? l10n.animeAddedToBookmarks
                                                : l10n.animeCouldNotBeAdded,
                                            type: result.isSaved
                                                ? ToastificationType.info
                                                : ToastificationType.error,
                                          );
                                        },
                                      );
                                    },
                                    builder: (context, state) {
                                      return _ActionButton(
                                        icon: state.maybeWhen(
                                          loading: () => Iconsax.refresh_copy,
                                          orElse: () => Iconsax.bookmark_2_copy,
                                        ),
                                        onPressed: state.maybeWhen(
                                          loading: () => null,
                                          orElse: () => () async {
                                            await context
                                                .read<SaveAnimeCubit>()
                                                .saveAnime(
                                                  media: widget.media,
                                                  image: coverImage,
                                                );
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(width: 8),
                                  _ActionButton(
                                    icon: Iconsax.send_2_copy,
                                    onPressed: () async {
                                      await CommonHelper.launchInBrowser(
                                        '${AppLinks.anilistTrack}/${widget.media.anilist.id}',
                                      );
                                    },
                                  ),
                                  const SizedBox(width: 8),
                                  _ActionButton(
                                    icon: Iconsax.share_copy,
                                    onPressed: () async {
                                      await CommonHelper.shareUrl(
                                        context,
                                        url:
                                            '${AppLinks.anilistTrack}/${widget.media.anilist.id}',
                                      );
                                    },
                                  ),
                                ],
                              ).fancyEntrance(),
                              const SizedBox(height: 28),
                              _ExpandableDescription(description: description)
                                  .fancyEntrance(index: 1),
                              if (characters.isNotEmpty) ...[
                                const SizedBox(height: 32),
                                Text(
                                  l10n.characters,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ).fancyEntrance(index: 2),
                                const SizedBox(height: 16),
                                SizedBox(
                                  height: 110,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: characters.length,
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(width: 12),
                                    itemBuilder: (context, index) {
                                      final character = characters[index].node;

                                      return CharacterCard(
                                        image: character.image.medium,
                                        name: character.name.full,
                                      );
                                    },
                                  ),
                                ).fancyEntrance(index: 3),
                              ],
                              if (creators.isNotEmpty) ...[
                                const SizedBox(height: 5),
                                Text(
                                  l10n.creators,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ).fancyEntrance(index: 4),
                                const SizedBox(height: 16),
                                SizedBox(
                                  height: 110,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: creators.length,
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(width: 12),
                                    itemBuilder: (context, index) {
                                      final creator = creators[index].node;

                                      return CharacterCard(
                                        image: creator.image.medium,
                                        name: creator.name.full,
                                      );
                                    },
                                  ),
                                ).fancyEntrance(index: 5),
                              ],
                              const SizedBox(height: 32),
                              Text(
                                l10n.episode,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ).fancyEntrance(index: 6),
                              const SizedBox(height: 16),
                              EpisodeCard(media: widget.media)
                                  .fancyEntrance(index: 7),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SafeArea(
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: IconButton.filledTonal(
                          onPressed: () => GoRouter.of(context).pop(),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black.withValues(
                              alpha: 0.35,
                            ),
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Iconsax.arrow_left_2_copy),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _ExpandableDescription extends StatefulWidget {
  const new({required this.description});

  final String description;

  @override
  State<_ExpandableDescription> createState() => _ExpandableDescriptionState();
}

class _ExpandableDescriptionState extends State<_ExpandableDescription> {
  static const _maxLines = 4;

  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textStyle = theme.textTheme.bodyMedium?.copyWith(
      height: 1.7,
      color: theme.colorScheme.onSurfaceVariant,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final textPainter = TextPainter(
          text: TextSpan(text: widget.description, style: textStyle),
          maxLines: _maxLines,
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout(maxWidth: constraints.maxWidth);

        final hasOverflow = textPainter.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.description,
              maxLines: _expanded ? null : _maxLines,
              overflow: _expanded
                  ? TextOverflow.visible
                  : TextOverflow.ellipsis,
              style: textStyle,
            ),
            if (hasOverflow)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: GestureDetector(
                  onTap: () => setState(() => _expanded = !_expanded),
                  child: Text(
                    _expanded ? 'Show less' : 'Read more',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ActionButton extends StatelessWidget {
  const new({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      style: IconButton.styleFrom(
        minimumSize: const Size(46, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
