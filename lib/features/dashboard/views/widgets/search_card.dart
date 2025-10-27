import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';

class SearchCard extends StatefulWidget {
  const SearchCard({required this.media, super.key});
  final TraceMoeResultDto media;

  @override
  State<SearchCard> createState() => _SearchCardState();
}

class _SearchCardState extends State<SearchCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.popAndPushNamed(
        context,
        AppRouter.searchRoute,
        arguments: widget.media.video,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          border: Border.fromBorderSide(
            BorderSide(
              color: Colors.grey,
              width: 0.5,
            ),
          ),
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            left: 10,
            top: 12,
            right: 10,
            bottom: 12,
          ),
          child: Center(
            child: Row(
              children: [
                SizedBox(
                  height: 50,
                  width: 50,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(
                          widget.media.image,
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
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
                            width: 120,
                            child: Text(
                              widget.media.anilist.title.romaji!,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: AppColors.primaryBlack,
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
                                'Episode: ${widget.media.episode}',
                                style:
                                    Theme.of(
                                      context,
                                    ).textTheme.bodyLarge?.copyWith(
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
                          color: AppColors.customIndigo,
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
      ),
    );
  }
}
