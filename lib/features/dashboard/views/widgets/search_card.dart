import 'dart:io';

import 'package:aira/core/core.dart';
import 'package:flutter/material.dart';

class SearchCard extends StatefulWidget {
  const SearchCard({super.key, this.imageUrl});
  final File? imageUrl;

  @override
  State<SearchCard> createState() => _SearchCardState();
}

class _SearchCardState extends State<SearchCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: GestureDetector(
        onTap: () => Navigator.popAndPushNamed(
          context,
          AppRouter.searchRoute,
          arguments: widget.imageUrl,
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
                        image: FileImage(
                          widget.imageUrl!,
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
                              'Darling in the Franxx',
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
                                'Episode: 22',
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
                        '10:22-15:30',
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
