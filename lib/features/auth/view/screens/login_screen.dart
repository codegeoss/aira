import 'dart:async';

import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailAddressTextEditingController = TextEditingController(
    text: kDebugMode ? 'denzelgatugu@gmail.com' : '',
  );
  final _passwordTextEditingController = TextEditingController(
    text: kDebugMode ? 'Denzel@123' : '',
  );
  final _formKey = GlobalKey<FormState>();
  bool _isObscured = true;

  @override
  void initState() {
    super.initState();

    _emailAddressTextEditingController.addListener(_onFieldChanged);
    _passwordTextEditingController.addListener(_onFieldChanged);
  }

  void _onFieldChanged() => setState(() {});

  @override
  void dispose() {
    _emailAddressTextEditingController
      ..removeListener(_onFieldChanged)
      ..dispose();
    _passwordTextEditingController
      ..removeListener(_onFieldChanged)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final l10n = context.l10n;
    final isDarkMode = context.isDarkMode;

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
                color: isDarkMode ? Colors.black : Colors.white,
              ),
            ),
            Text(
              l10n.letsLogYouIn,
              softWrap: true,
              style: AppStyles.kTextFieldLabelStyle.copyWith(
                fontSize: 14,
                color: isDarkMode ? Colors.black : Colors.white,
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
          child: AutofillGroup(
            child: Column(
              children: [
                SizedBox(height: size.height * 0.025),
                Text(
                  l10n.letsLogYouIn,
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ).fancyEntrance(index: 1),
                SizedBox(height: size.height * 0.009),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 70),
                  child: Text(
                    l10n.pleaseEnterAndConfirmYourEmail,
                    textAlign: TextAlign.center,
                    style: AppStyles.kTextFieldLabelStyle.copyWith(
                      color: AppColors.customGrey,
                    ),
                  ),
                ).fancyEntrance(index: 2),
                SizedBox(height: size.height * 0.04),
                CustomTextField(
                  label: l10n.emailAddress,
                  hintText: l10n.enterEmail,
                  keyBoard: TextInputType.emailAddress,
                  textCapitalization: TextCapitalization.none,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value!.trim().isEmpty) {
                      return l10n.inputEmail;
                    } else if (!ValidationHelper.validateEmail(value)) {
                      return l10n.inputValidEmail;
                    }
                    return null;
                  },
                  textEditingController: _emailAddressTextEditingController,
                ).fancyEntrance(),
                SizedBox(height: size.height * 0.035),
                CustomTextField(
                  textEditingController: _passwordTextEditingController,
                  autofillHints: const [AutofillHints.password],
                  validator: (value) {
                    if (value!.trim().isEmpty) {
                      return l10n.inputPassword;
                    }
                    return null;
                  },
                  keyBoard: TextInputType.visiblePassword,
                  obscure: _isObscured,
                  label: l10n.password,
                  hintText: l10n.enterPassword,
                  textInputAction: TextInputAction.done,
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => _isObscured = !_isObscured),
                    icon: Icon(
                      _isObscured
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: AppColors.customGrey,
                      size: 20,
                    ),
                  ),
                ).fancyEntrance(index: 1),
                SizedBox(height: size.height * 0.018),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () =>
                        GoRouter.of(context)
                            .pushNamed(AppRouter.forgotPasswordRoute),
                    child: Text(
                      l10n.forgotPassword,
                      style: AppStyles.kTextFieldLabelStyle.copyWith(
                        color: AppColors.customIndigo,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ).fancyEntrance(index: 2),
                SizedBox(height: size.height * 0.04),
                BlocConsumer<LoginUserCubit, LoginUserState>(
                  listener: (context, state) {
                    state.mapOrNull(
                      error: (result) => NotificationHelper.showToast(
                        context,
                        message: result.error,
                      ),
                      loaded: (result) {
                        if (result.user != null) {
                          GoRouter.of(context).goNamed(AppRouter.landingRoute);
                        } else {
                          NotificationHelper.showToast(
                            context,
                            message: l10n.somethingWentWrong,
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
                            _passwordTextEditingController.text.isEmpty &&
                                _emailAddressTextEditingController.text.isEmpty
                            ? null
                            : () async {
                                if (_formKey.currentState!.validate()) {
                                  TextInput.finishAutofillContext();

                                  await context
                                      .read<LoginUserCubit>()
                                      .loginUser(
                                        email:
                                            _emailAddressTextEditingController
                                                .text,
                                        password:
                                            _passwordTextEditingController.text,
                                      );
                                }
                              },
                      ),
                      child: state.maybeWhen(
                        loading: LoadingIndicator.new,
                        orElse: () => Text(
                          l10n.login,
                          style: AppStyles.kTextFieldLabelStyle.copyWith(
                            color: _passwordTextEditingController.text.isEmpty
                                ? AppColors.customGrey
                                : Colors.white,
                          ),
                        ),
                      ),
                    );
                  },
                ).fancyEntrance(index: 3),
                SizedBox(height: size.height * 0.024),
                Container(
                  alignment: Alignment.center,
                  child: Text.rich(
                    style: AppStyles.kTextFieldLabelStyle.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.customGrey,
                      fontFamily: GoogleFonts.manrope().fontFamily,
                    ),
                    TextSpan(
                      text: l10n.dontHaveAnAccount,
                      style: AppStyles.kTextFieldLabelStyle.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.customGrey,
                      ),
                      children: [
                        TextSpan(
                          text: l10n.register,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: AppColors.customIndigo,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              context
                                  .read<UpdateUserDetailsCubit>()
                                  .updateUserDetails(
                                    userDetails: UserDto(
                                      email: _emailAddressTextEditingController
                                          .text,
                                    ),
                                  );

                              unawaited(
                                GoRouter.of(context)
                                    .pushNamed(AppRouter.personalRegisterRoute),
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
      ),
    );
  }
}
