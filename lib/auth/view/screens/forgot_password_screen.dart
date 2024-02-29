import 'package:aira/auth/auth.dart';
import 'package:aira/components/components.dart';
import 'package:aira/constants/constants.dart';
import 'package:flutter/material.dart';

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
    return Scaffold(
      appBar: MainAppBar(
        child: Column(
          children: [
            const Spacer(),
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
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
                  'Forgot password',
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
                'Forgot password',
                style: AppStyles.kTextFieldLabelStyle.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: size.height * 0.009),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 80),
                child: Text(
                  "We'll send a validation link to this email",
                  textAlign: TextAlign.center,
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    color: AppColours.customGrey,
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.04),
              CustomTextField(
                label: 'Email address*',
                hintText: 'Enter email address',
                textEditingController: _emailAddressTextEditingController,
                keyBoard: TextInputType.emailAddress,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return 'Input email address';
                  } else if (!InputValidation.validateEmail(value)) {
                    return 'Input a valid email address';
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
                  'Proceed',
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    color: _emailAddressTextEditingController.text.isEmpty
                        ? AppColours.customGrey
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
