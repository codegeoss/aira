import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class BookmarksScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  final _emailAddressTextEditingController = TextEditingController();

  @override
  void initState() {
    _emailAddressTextEditingController.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  @override
  void dispose() {
    _emailAddressTextEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final l10n = context.l10n;
    return Scaffold(
      appBar: MainAppBar(
        child: Column(
          children: [
            const Spacer(),
            Row(
              children: [
                GestureDetector(
                  onTap: () => GoRouter.of(context).pop(),
                  child: Icon(
                    Iconsax.arrow_left_2_copy,
                    color: context.isDarkMode ? Colors.black : Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 20),
                Text(
                  l10n.bookmarks,
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    color: context.isDarkMode ? Colors.black : Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 24,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: RefreshIndicator.adaptive(
        onRefresh: () async =>
            await context.read<FetchAnimeCubit>().fetchAnime(),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppStyles.kAppPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.0125),
              CustomTextField(
                label: l10n.search,
                hintText: l10n.searchAnime,
                textEditingController: _emailAddressTextEditingController,
                keyBoard: TextInputType.emailAddress,
                validator: (value) {
                  return null;
                },
                onChanged: (value) =>
                    context.read<FetchAnimeCubit>().searchAnime(value),
              ).fancyEntrance(),
              SizedBox(height: size.height * 0.025),
              Text(
                l10n.anime,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: AppSizes.fontSizeLg,
                ),
              ).fancyEntrance(index: 1),
              SizedBox(height: size.height * 0.0125),
              BlocBuilder<FetchAnimeCubit, FetchAnimeState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    orElse: () => AnimeErrorState(
                      onRetry: () async =>
                          await context.read<FetchAnimeCubit>().fetchAnime(),
                    ),
                    loading: () => ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return const ShimmerWidget.rectangular(height: 90)
                            .fancyEntrance(index: index);
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(height: size.height * 0.02),
                      itemCount: 10,
                    ),
                    loaded: (result) {
                      if (result.isEmpty) {
                        return Center(child: Text(l10n.noBookmarksYet));
                      }

                      return ListView.separated(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: result.length,
                        itemBuilder: (context, index) {
                          final item = result[index];
                          return SearchCard(
                            image: item.image,
                            media: item,
                          ).fancyEntrance(index: index);
                        },
                        separatorBuilder: (context, index) =>
                            SizedBox(height: size.height * 0.02),
                      );
                    },
                  );
                },
              ),
              SizedBox(height: size.height * 0.024),
            ],
          ),
        ),
      ),
    );
  }
}
