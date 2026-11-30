import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class SecurityRegistrationScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SecurityRegistrationScreen> createState() =>
      _SecurityRegistrationScreenState();
}

class _SecurityRegistrationScreenState
    extends State<SecurityRegistrationScreen> {
  final _passwordTextEditingController = TextEditingController();
  final _confirmPasswordTextEditingController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isObscured = true;
  bool _hasObscured = true;

  bool _isStrong = false;

  @override
  void initState() {
    _passwordTextEditingController.addListener(() {
      setState(() {});
    });
    _confirmPasswordTextEditingController.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  @override
  void dispose() {
    _passwordTextEditingController.dispose();
    _confirmPasswordTextEditingController.dispose();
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
                color: Colors.white,
              ),
            ),
            Text(
              l10n.letsLogYouIn,
              softWrap: true,
              style: AppStyles.kTextFieldLabelStyle.copyWith(
                color: Colors.white,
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
                  currentStep: 2,
                  size: 6,
                  selectedColor: Color(0xFFFF4A00),
                  unselectedColor: Color(0xFFDEE3EB),
                  roundedEdges: Radius.circular(10),
                ).fancyEntrance(),
                SizedBox(height: size.height * 0.025),
                Text(
                  l10n.securityDetails,
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ).fancyEntrance(index: 1),
                SizedBox(height: size.height * 0.009),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 70),
                  child: Text(
                    l10n.inputYourSecurityDetails,
                    textAlign: TextAlign.center,
                    style: AppStyles.kTextFieldLabelStyle.copyWith(
                      color: AppColors.customGrey,
                    ),
                  ),
                ).fancyEntrance(index: 2),
                SizedBox(height: size.height * 0.04),
                CustomTextField(
                  textEditingController: _passwordTextEditingController,
                  autofillHints: const [AutofillHints.newPassword],
                  validator: (value) {
                    if (value!.trim().isEmpty) {
                      return l10n.inputPassword;
                    } else if (!_isStrong) {
                      return l10n.passwordDoesNotMeetRequirements;
                    }
                    return null;
                  },
                  keyBoard: TextInputType.visiblePassword,
                  obscure: _isObscured,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _isObscured = !_isObscured;
                      });
                    },
                    icon: _isObscured
                        ? const Icon(
                            Icons.visibility_outlined,
                            color: AppColors.customGrey,
                          )
                        : const Icon(
                            Icons.visibility_off_outlined,
                            color: AppColors.customGrey,
                          ),
                  ),
                  label: l10n.password,
                  hintText: l10n.enterPassword,
                ).fancyEntrance(index: 3),
                SizedBox(height: size.height * 0.03),
                CustomTextField(
                  validator: (value) {
                    if (value!.trim().isEmpty) {
                      return l10n.inputConfirmPassword;
                    } else if (value.trim() !=
                        _passwordTextEditingController.text) {
                      return l10n.passwordDoesNotMatch;
                    }
                    return null;
                  },
                  textEditingController: _confirmPasswordTextEditingController,
                  keyBoard: TextInputType.visiblePassword,
                  obscure: _hasObscured,
                  suffixIcon: IconButton(
                    onPressed: () => setState(() {
                      _hasObscured = !_hasObscured;
                    }),
                    icon: _hasObscured
                        ? const Icon(
                            Icons.visibility_outlined,
                            color: AppColors.customGrey,
                          )
                        : const Icon(
                            Icons.visibility_off_outlined,
                            color: AppColors.customGrey,
                          ),
                  ),
                  label: l10n.confirmPassword,
                  hintText: l10n.reenterPassword,
                ).fancyEntrance(index: 4),
                SizedBox(height: size.height * 0.04),
                BlocConsumer<RegisterUserCubit, RegisterUserState>(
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
                                _confirmPasswordTextEditingController
                                    .text
                                    .isEmpty
                            ? null
                            : () async {
                                if (_formKey.currentState!.validate()) {
                                  TextInput.finishAutofillContext();

                                  await context
                                      .read<RegisterUserCubit>()
                                      .registerUser(
                                        password:
                                            _passwordTextEditingController.text,
                                      );
                                }
                              },
                      ),
                      child: state.maybeWhen(
                        loading: LoadingIndicator.new,
                        orElse: () => Text(
                          l10n.register,
                          style: AppStyles.kTextFieldLabelStyle.copyWith(
                            color:
                                _passwordTextEditingController.text.isEmpty &&
                                    _confirmPasswordTextEditingController
                                        .text
                                        .isEmpty
                                ? AppColors.customGrey
                                : Colors.white,
                          ),
                        ),
                      ),
                    );
                  },
                ).fancyEntrance(index: 5),
                SizedBox(height: size.height * 0.024),
                Container(
                  alignment: Alignment.center,
                  child: Text.rich(
                    TextSpan(
                      text: l10n.alreadyHaveAnAccount,
                      style: AppStyles.kTextFieldLabelStyle.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.customGrey,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: l10n.login,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: AppColors.customIndigo,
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
                ).fancyEntrance(index: 6),
                SizedBox(height: size.height * 0.024),
                AnimatedBuilder(
                  animation: _passwordTextEditingController,
                  builder: (context, child) {
                    final password = _passwordTextEditingController.text;

                    return PasswordStrengthChecker(
                      onStrengthChanged: ({required isStrong}) => setState(() {
                        _isStrong = isStrong;
                      }),
                      password: password,
                    );
                  },
                ).fancyEntrance(index: 7),
                SizedBox(height: size.height * 0.024),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
