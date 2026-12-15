import 'package:aira/common/common.dart';
import 'package:aira/features/auth/auth.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailAddressTextEditingController = TextEditingController();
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
          children: [
            const Spacer(),
            Row(
              children: [
                GestureDetector(
                  onTap: () => GoRouter.of(context).pop(),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 20),
                Text(
                  l10n.forgotPassword,
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 24,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppStyles.kAppPadding),
        physics: const BouncingScrollPhysics(),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: size.height * 0.025),
              Text(
                l10n.forgotPassword,
                style: AppStyles.kTextFieldLabelStyle.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: size.height * 0.009),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 80),
                child: Text(
                  l10n.wellSendAValidationLinkToThisEmail,
                  textAlign: TextAlign.center,
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    color: AppColors.customGrey,
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.04),
              CustomTextField(
                label: l10n.emailAddress,
                hintText: l10n.enterEmail,
                textEditingController: _emailAddressTextEditingController,
                keyBoard: TextInputType.emailAddress,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return l10n.inputEmail;
                  } else if (!ValidationHelper.validateEmail(value)) {
                    return l10n.inputValidEmail;
                  }
                  return null;
                },
                onChanged: (value) {
                  return;
                },
              ),
              SizedBox(height: size.height * 0.03),
              BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
                listener: (context, state) {
                  state.mapOrNull(
                    error: (result) => NotificationHelper.showToast(
                      context,
                      message: result.error,
                    ),
                    loaded: (_) {
                      NotificationHelper.showToast(
                        context,
                        message: l10n.passwordResetLinkSent,
                      );
                      GoRouter.of(context).pop();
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
                                await context
                                    .read<ForgotPasswordCubit>()
                                    .forgotPassword(
                                      _emailAddressTextEditingController.text,
                                    );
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
              ),
              SizedBox(height: size.height * 0.024),
            ],
          ),
        ),
      ),
    );
  }
}
