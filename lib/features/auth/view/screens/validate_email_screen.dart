import 'dart:async';

import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ValidateEmailScreen extends StatefulWidget {
  const ValidateEmailScreen({super.key});

  @override
  State<ValidateEmailScreen> createState() => _ValidateEmailScreenState();
}

class _ValidateEmailScreenState extends State<ValidateEmailScreen> {
  final _emailAddressTextEditingController = TextEditingController(
    text: kDebugMode ? 'denzelgatugu@gmail.com' : '',
  );
  final _formKey = GlobalKey<FormState>();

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
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            Text(
              l10n.welcome,
              style: AppStyles.kTextFieldLabelStyle.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: context.isDarkMode ? Colors.black : Colors.white,
              ),
            ),
            Text(
              l10n.letsLogYouIn,
              softWrap: true,
              style: AppStyles.kTextFieldLabelStyle.copyWith(
                color: context.isDarkMode ? Colors.black : Colors.white,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: AppStyles.kAppPadding),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: size.height * 0.025),
              Text(
                l10n.yourEmailAddress,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ).fancyEntrance(),
              SizedBox(height: size.height * 0.009),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 60),
                child: Text(
                  l10n.pleaseEnterAndConfirmYourEmail,
                  textAlign: TextAlign.center,
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    color: AppColors.customGrey,
                  ),
                ),
              ).fancyEntrance(index: 1),
              SizedBox(height: size.height * 0.04),
              CustomTextField(
                label: l10n.emailAddress,
                hintText: l10n.enterEmail,
                keyBoard: TextInputType.emailAddress,
                textCapitalization: TextCapitalization.none,
                textInputAction: TextInputAction.done,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return l10n.inputEmail;
                  } else if (!InputValidation.validateEmail(value)) {
                    return l10n.inputValidEmail;
                  }
                  return null;
                },
                textEditingController: _emailAddressTextEditingController,
              ).fancyEntrance(index: 2),
              SizedBox(height: size.height * 0.03),
              BlocConsumer<UserExistsCubit, UserExistsState>(
                listener: (context, state) {
                  state.mapOrNull(
                    error: (result) => NotificationHelper.showToast(
                      context,
                      message: result.error,
                    ),
                    loaded: (result) {
                      if (result.userExists) {
                        unawaited(
                          GoRouter.of(context).pushNamed(AppRouter.loginRoute),
                        );
                      } else {
                        unawaited(
                          GoRouter.of(context).pushNamed(
                            AppRouter.personalRegisterRoute,
                            extra: _emailAddressTextEditingController.text,
                          ),
                        );
                      }
                    },
                  );
                },
                builder: (context, state) {
                  return BlockButtonWidget(
                    onPressed: state.maybeWhen(
                      loading: () => null,
                      orElse: () =>
                          _emailAddressTextEditingController.text.isEmpty
                          ? null
                          : () async {
                              if (_formKey.currentState!.validate()) {
                                context
                                    .read<UpdateUserDetailsCubit>()
                                    .updateUserDetails(
                                      userDetails: UserDto(
                                        email:
                                            _emailAddressTextEditingController
                                                .text,
                                      ),
                                    );

                                await context
                                    .read<UserExistsCubit>()
                                    .checkUserExists();
                              }
                            },
                    ),
                    child: state.maybeWhen(
                      loading: LoadingIndicator.new,
                      orElse: () => Text(
                        l10n.proceed,
                        style: AppStyles.kTextFieldLabelStyle.copyWith(
                          color: _emailAddressTextEditingController.text.isEmpty
                              ? AppColors.customGrey
                              : Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ).fancyEntrance(index: 3),
              SizedBox(
                height: size.height * 0.024,
              ),
              Container(
                alignment: Alignment.center,
                child: Text.rich(
                  TextSpan(
                    text: l10n.dontHaveAnAccount,
                    style: AppStyles.kTextFieldLabelStyle.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.customGrey,
                      fontFamily: GoogleFonts.inter().fontFamily,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: l10n.register,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AppColors.customIndigo,
                          fontFamily: GoogleFonts.inter().fontFamily,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context
                                .read<UpdateUserDetailsCubit>()
                                .updateUserDetails(
                                  userDetails: UserDto(
                                    email:
                                        _emailAddressTextEditingController.text,
                                  ),
                                );
                            unawaited(
                              GoRouter.of(context).pushNamed(
                                AppRouter.personalRegisterRoute,
                              ),
                            );
                          },
                      ),
                    ],
                  ),
                ),
              ).fancyEntrance(index: 4),
              SizedBox(height: size.height * 0.024),
            ],
          ),
        ),
      ),
    );
  }
}
