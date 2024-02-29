import 'package:aira/auth/auth.dart';
import 'package:aira/components/components.dart';
import 'package:aira/constants/constants.dart';
import 'package:aira/router/router.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

class PersonalRegistrationScreen extends StatefulWidget {
  const PersonalRegistrationScreen({super.key});

  @override
  State<PersonalRegistrationScreen> createState() =>
      _PersonalRegistrationScreenState();
}

class _PersonalRegistrationScreenState
    extends State<PersonalRegistrationScreen> {
  final _usernameTextEditingController = TextEditingController();
  final _emailTextEditingController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    _usernameTextEditingController.addListener(() {
      setState(() {});
    });
    _emailTextEditingController.addListener(() {
      setState(() {});
    });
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
                currentStep: 1,
                size: 6,
                selectedColor: Color(0xFFFF4A00),
                unselectedColor: Color(0xFFDEE3EB),
                roundedEdges: Radius.circular(10),
              ),
              SizedBox(height: size.height * 0.025),
              Text(
                'Personal details',
                style: AppStyles.kTextFieldLabelStyle.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: size.height * 0.009),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 70),
                child: Text(
                  'Input your personal details to complete registration',
                  textAlign: TextAlign.center,
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    color: AppColours.customGrey,
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.04),
              CustomTextField(
                hintText: 'Enter username',
                label: 'Username*',
                textEditingController: _usernameTextEditingController,
                keyBoard: TextInputType.text,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return 'Input username';
                  }

                  return null;
                },
                onChanged: (value) {},
              ),
              SizedBox(height: size.height * 0.02),
              CustomTextField(
                label: 'Email address*',
                hintText: 'Enter email address',
                keyBoard: TextInputType.emailAddress,
                textCapitalization: TextCapitalization.none,
                textInputAction: TextInputAction.done,
                validator: (value) {
                  if (value!.trim().isEmpty) {
                    return 'Input email address';
                  } else if (!InputValidation.validateEmail(value)) {
                    return 'Input a valid email address';
                  }
                  return null;
                },
                textEditingController: _emailTextEditingController,
                onChanged: (value) {},
              ),
              SizedBox(height: size.height * 0.03),
              BlockButtonWidget(
                onPressed: _usernameTextEditingController.text.isEmpty &&
                        _emailTextEditingController.text.isEmpty
                    ? null
                    : () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.pushNamed(
                            context,
                            AppRouter.securityRegisterRoute,
                          );
                        }
                      },
                child: Text(
                  'Next',
                  style: AppStyles.kTextFieldLabelStyle.copyWith(
                    color: _usernameTextEditingController.text.isEmpty &&
                            _emailTextEditingController.text.isEmpty
                        ? AppColours.customGrey
                        : Colors.white,
                  ),
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              Container(
                alignment: Alignment.center,
                child: Text.rich(
                  TextSpan(
                    text: 'Already have an account? ',
                    style: AppStyles.kTextFieldLabelStyle.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColours.customGrey,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: 'Login',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AppColours.customIndigo,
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
              ),
              SizedBox(height: size.height * 0.024),
            ],
          ),
        ),
      ),
    );
  }
}
