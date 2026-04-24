import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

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
                const SizedBox(
                  width: 20,
                ),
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
                  } else if (!InputValidation.validateEmail(value)) {
                    return l10n.inputValidEmail;
                  }
                  return null;
                },
                onChanged: (value) {
                  return;
                },
              ),
              SizedBox(height: size.height * 0.03),
              BlockButtonWidget(
                onPressed: _emailAddressTextEditingController.text.isEmpty
                    ? null
                    : () {
                        if (_formKey.currentState!.validate()) {}
                      },
                child: Text(
                  l10n.proceed,
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    color: _emailAddressTextEditingController.text.isEmpty
                        ? AppColors.customGrey
                        : Colors.white,
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.024),
            ],
          ),
        ),
      ),
    );
  }
}
