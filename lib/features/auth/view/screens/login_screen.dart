import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _passwordTextEditingController = TextEditingController(
    text: kDebugMode ? 'Denzel@123' : '',
  );
  final _formKey = GlobalKey<FormState>();
  bool _isObscured = true;

  @override
  void initState() {
    _passwordTextEditingController.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  @override
  void dispose() {
    _passwordTextEditingController.dispose();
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
                l10n.yourPassword,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ).fancyEntrance(),
              SizedBox(height: size.height * 0.009),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 60),
                child: Text(
                  l10n.pleaseEnterYourPassword,
                  textAlign: TextAlign.center,
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    color: AppColors.customGrey,
                  ),
                ),
              ).fancyEntrance(index: 1),
              SizedBox(height: size.height * 0.04),
              CustomTextField(
                textEditingController: _passwordTextEditingController,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return l10n.inputPassword;
                  }
                  return null;
                },
                onChanged: (value) {},
                keyBoard: TextInputType.visiblePassword,
                obscure: _isObscured,
                label: l10n.password,
                hintText: l10n.enterPassword,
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
              ).fancyEntrance(index: 2),
              SizedBox(height: size.height * 0.02),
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
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ).fancyEntrance(index: 3),
              SizedBox(height: size.height * 0.04),
              BlocConsumer<LoginUserCubit, LoginUserState>(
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
                      orElse: () => _passwordTextEditingController.text.isEmpty
                          ? null
                          : () async {
                              if (_formKey.currentState!.validate()) {
                                await context.read<LoginUserCubit>().loginUser(
                                  password: _passwordTextEditingController.text,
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
              ).fancyEntrance(index: 4),
              SizedBox(height: size.height * 0.024),
            ],
          ),
        ),
      ),
    );
  }
}
