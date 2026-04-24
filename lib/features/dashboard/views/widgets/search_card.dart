import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SearchCard extends StatefulWidget {
  const SearchCard({required this.media, required this.image, super.key});
  final String image;
  final TraceMoeResultDto media;

  @override
  State<SearchCard> createState() => _SearchCardState();
}

class _SearchCardState extends State<SearchCard> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final l10n = context.l10n;
    return GestureDetector(
      onTap: () => GoRouter.of(context).pushNamed(
        AppRouter.animeDetailsRoute,
        extra: widget.media,
      ),
      child: Container(
        padding: const EdgeInsets.only(
          left: 10,
          top: 12,
          right: 10,
          bottom: 12,
        ),
        decoration: BoxDecoration(
          color: context.isDarkMode ? Colors.black : AppColors.white,
          border: Border.all(
            color: Colors.grey,
            width: 0.5,
          ),
          borderRadius: const BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        child: Center(
          child: Row(
            children: [
              InternetImage(
                imageUrl: widget.image,
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: size.width / 3,
                          child: Text(
                            widget.media.anilist.title.romaji!,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  overflow: TextOverflow.ellipsis,
                                ),
                            maxLines: 1,
                            softWrap: true,
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          width: 100,
                          height: 25,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSizes.sm,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.customIndigo.withValues(
                              alpha: 0.1,
                            ),
                            borderRadius: const BorderRadius.all(
                              Radius.circular(15),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              '${l10n.episode}: '
                              '${widget.media.episode?.value ?? '--'}',
                              style:
                                  Theme.of(
                                    context,
                                  ).textTheme.bodyLarge?.copyWith(
                                    overflow: TextOverflow.ellipsis,
                                    color: AppColors.customIndigo,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${widget.media.from.toMmSs()}-'
                      '${widget.media.to.toMmSs()}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.customGrey,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
