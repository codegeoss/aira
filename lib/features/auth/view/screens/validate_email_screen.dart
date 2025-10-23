import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ValidateEmailScreen extends StatefulWidget {
  const ValidateEmailScreen({super.key});

  @override
  State<ValidateEmailScreen> createState() => _ValidateEmailScreenState();
}

class _ValidateEmailScreenState extends State<ValidateEmailScreen> {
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
            children: [
              SizedBox(height: size.height * 0.025),
              const Text(
                'Your email address',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: size.height * 0.009),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 60),
                child: Text(
                  'Please enter and confirm your email address',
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
                keyBoard: TextInputType.emailAddress,
                textCapitalization: TextCapitalization.none,
                textInputAction: TextInputAction.done,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return 'Input email address';
                  } else if (!InputValidation.validateEmail(value)) {
                    return 'Input a valid email address';
                  }
                  return null;
                },
                textEditingController: _emailAddressTextEditingController,
              ),
              SizedBox(height: size.height * 0.03),
              BlockButtonWidget(
                onPressed: _emailAddressTextEditingController.text.isEmpty
                    ? null
                    : () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.pushNamed(context, AppRouter.loginRoute);
                        }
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
              SizedBox(
                height: size.height * 0.024,
              ),
              Container(
                alignment: Alignment.center,
                child: Text.rich(
                  TextSpan(
                    text: "Don't have an account? ",
                    style: AppStyles.kTextFieldLabelStyle.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColours.customGrey,
                      fontFamily: GoogleFonts.roboto().fontFamily,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: 'Register',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AppColours.customIndigo,
                          fontFamily: GoogleFonts.roboto().fontFamily,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pushNamed(
                              context,
                              AppRouter.personalRegisterRoute,
                            );
                          },
                      ),
                    ],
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
