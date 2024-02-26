import 'package:aira/components/components.dart';
import 'package:aira/constants/constants.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _passwordTextEditingController = TextEditingController();
  bool _isObscured = false;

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
        padding: const EdgeInsets.symmetric(horizontal: AppStyles.kAppPadding),
        child: Column(
          children: [
            SizedBox(height: size.height * 0.025),
            const Text(
              'Your password',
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
                'Please enter your password to log in',
                textAlign: TextAlign.center,
                style: AppStyles.kTextFieldLabelStyle.copyWith(
                  color: AppColours.customGrey,
                ),
              ),
            ),
            SizedBox(height: size.height * 0.04),
            CustomTextField(
              textEditingController: _passwordTextEditingController,
              validator: (value) {return null;},
              onChanged: (value) {},
              keyBoard: TextInputType.text,
              obscure: _isObscured,
              label: 'Password',
              hintText: 'Enter password',
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _isObscured = !_isObscured;
                  });
                },
                icon: _isObscured
                    ? const Icon(
                        Icons.visibility_outlined,
                        color: AppColours.customGrey,
                      )
                    : const Icon(
                        Icons.visibility_off_outlined,
                        color: AppColours.customGrey,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
