import 'dart:async';

import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class PersonalRegistrationScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<PersonalRegistrationScreen> createState() =>
      _PersonalRegistrationScreenState();
}

class _PersonalRegistrationScreenState
    extends State<PersonalRegistrationScreen> {
  final _usernameTextEditingController = TextEditingController();
  final _emailTextEditingController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final UserDto? _user = locator<HiveService>().retrieveUserDetails();

  @override
  void initState() {
    _usernameTextEditingController.addListener(() {
      setState(() {});
    });
    _emailTextEditingController
      ..addListener(() {
        setState(() {});
      })
      ..text = _user?.email ?? '';
    super.initState();
  }

  @override
  void dispose() {
    _usernameTextEditingController.dispose();
    _emailTextEditingController.dispose();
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
          child: AutofillGroup(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const StepProgressIndicator(
                  totalSteps: 2,
                  currentStep: 1,
                  size: 6,
                  selectedColor: Color(0xFFFF4A00),
                  unselectedColor: Color(0xFFDEE3EB),
                  roundedEdges: Radius.circular(10),
                ).fancyEntrance(),
                SizedBox(height: size.height * 0.025),
                Text(
                  l10n.personalDetails,
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ).fancyEntrance(index: 1),
                SizedBox(height: size.height * 0.009),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 70),
                  child: Text(
                    l10n.inputYourPersonalDetails,
                    textAlign: TextAlign.center,
                    style: AppStyles.kTextFieldLabelStyle.copyWith(
                      color: AppColors.customGrey,
                    ),
                  ),
                ).fancyEntrance(index: 2),
                SizedBox(height: size.height * 0.04),
                CustomTextField(
                  hintText: l10n.enterUsername,
                  label: l10n.username,
                  autofillHints: const [AutofillHints.username],
                  textEditingController: _usernameTextEditingController,
                  keyBoard: TextInputType.text,
                  validator: ValidationHelper.validateName,
                ).fancyEntrance(index: 3),
                SizedBox(height: size.height * 0.03),
                CustomTextField(
                  label: l10n.emailAddress,
                  hintText: l10n.enterEmail,
                  autofillHints: const [AutofillHints.email],
                  keyBoard: TextInputType.emailAddress,
                  textCapitalization: TextCapitalization.none,
                  textInputAction: TextInputAction.done,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value!.trim().isEmpty) {
                      return l10n.inputEmail;
                    } else if (!ValidationHelper.validateEmail(value)) {
                      return l10n.inputValidEmail;
                    }
                    return null;
                  },
                  textEditingController: _emailTextEditingController,
                ).fancyEntrance(index: 3),
                SizedBox(height: size.height * 0.04),
                BlockButtonWidget(
                  onPressed:
                      _usernameTextEditingController.text.isEmpty &&
                          _emailTextEditingController.text.isEmpty
                      ? null
                      : () {
                          if (_formKey.currentState!.validate()) {
                            context
                                .read<UpdateUserDetailsCubit>()
                                .addUsernameEmail(
                                  name: _usernameTextEditingController.text,
                                  email: _emailTextEditingController.text,
                                );

                            unawaited(
                              GoRouter.of(context)
                                  .pushNamed(AppRouter.securityRegisterRoute),
                            );
                          }
                        },
                  child: Text(
                    l10n.next,
                    style: AppStyles.kTextFieldLabelStyle.copyWith(
                      color:
                          _usernameTextEditingController.text.isEmpty &&
                              _emailTextEditingController.text.isEmpty
                          ? AppColors.customGrey
                          : Colors.white,
                    ),
                  ),
                ).fancyEntrance(index: 4),
                const SizedBox(height: 24),
                Container(
                  alignment: Alignment.center,
                  child: Text.rich(
                    TextSpan(
                      text: l10n.alreadyHaveAnAccount,
                      style: AppStyles.kTextFieldLabelStyle.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.customGrey,
                        fontFamily: GoogleFonts.inter().fontFamily,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: l10n.login,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: AppColors.customIndigo,
                            fontFamily: GoogleFonts.inter().fontFamily,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              await GoRouter.of(context).pushReplacementNamed(
                                AppRouter.validateEmailRoute,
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
