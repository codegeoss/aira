import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class SecurityRegistrationScreen extends StatefulWidget {
  const SecurityRegistrationScreen({super.key});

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
    return Scaffold(
      appBar: MainAppBar(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            Text(
              'Welcome!',
              style: AppStyles.kTextFieldLabelStyle.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Text(
              "Let's log you in",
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
                'Security details',
                style: AppStyles.kTextFieldLabelStyle.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ).fancyEntrance(index: 1),
              SizedBox(height: size.height * 0.009),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 70),
                child: Text(
                  'Input your security details to complete registration',
                  textAlign: TextAlign.center,
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    color: AppColors.customGrey,
                  ),
                ),
              ).fancyEntrance(index: 2),
              SizedBox(height: size.height * 0.04),
              CustomTextField(
                textEditingController: _passwordTextEditingController,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return 'Input password';
                  } else if (!_isStrong) {
                    return 'Password does not meet requirements';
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
                label: 'Password',
                hintText: 'Enter password',
              ).fancyEntrance(index: 3),
              SizedBox(height: size.height * 0.03),
              CustomTextField(
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return 'Input confirm password';
                  } else if (value.trim() !=
                      _passwordTextEditingController.text) {
                    return 'Password does not match';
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
                label: 'Confirm Password',
                hintText: 'Re-enter password',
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
                      if (result.response.user != null &&
                          result.response.session != null) {
                        GoRouter.of(context).goNamed(AppRouter.landingRoute);
                      } else {
                        NotificationHelper.showToast(
                          context,
                          message: 'Something went wrong. Try again later',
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
                              _confirmPasswordTextEditingController.text.isEmpty
                          ? null
                          : () async {
                              if (_formKey.currentState!.validate()) {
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
                        'Register',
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
                    text: 'Already have an account? ',
                    style: AppStyles.kTextFieldLabelStyle.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.customGrey,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: 'Login',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AppColors.customIndigo,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () async {
                            await Navigator.of(context).pushReplacementNamed(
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
                    onStrengthChanged: ({required bool isStrong}) =>
                        setState(() {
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
    );
  }
}
