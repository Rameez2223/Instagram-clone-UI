import 'package:flutter/material.dart';
import 'package:instagram_ui/Screens/ResetPassword/resetScreen.dart';
import 'package:instagram_ui/Screens/loginScreen/login.dart';
import 'package:instagram_ui/Screens/signupScreen/sign.dart';
import 'package:instagram_ui/widgets/uihelper.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends State<ForgotScreen> {
  TextEditingController emailControlar = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff000000),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.lock_outline,
              size: 100,
            ),
            const SizedBox(
              height: 10,
            ),
            UiHelper.customline(
                text: 'Trouble logging in?',
                fontsize: 18,
                fontWeight: FontWeight.bold),
            UiHelper.customline(
                text: "Enter your email, phone, or username and we'll",
                fontsize: 16),
            UiHelper.customline(
                text: 'send you a link to get back into your account.',
                fontsize: 16),
            const SizedBox(
              height: 60,
            ),
            UiHelper.customText(
                controller: emailControlar,
                text: 'Email, Phone, or Username',
                hind: false,
                textInputType: TextInputType.text),
            const SizedBox(
              height: 15,
            ),
            UiHelper.customButtons(
                callback: () {
                  content(emailControlar.text, context, emailControlar);
                },
                buttonName: 'Send longin link',
                color: const Color(0xff3797EF)),
            const SizedBox(
              height: 80,
            ),
            UiHelper.forgot(
                callback: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: ((context) => const ResetScreen())));
                },
                text: "Can't reset your password?",
                fontWeight: FontWeight.bold,
                fontsize: 16),
            const SizedBox(
              height: 20,
            ),
            UiHelper.orDivider(),
            const SizedBox(
              height: 20,
            ),
            UiHelper.forgot(
                callback: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: ((context) => const SignupScreen())));
                },
                text: "Create new account",
                fontWeight: FontWeight.bold,
                fontsize: 16),
          ],
        ),
      ),
      floatingActionButton: UiHelper.customButtons(
        callback: () {
          Navigator.push(context,
              MaterialPageRoute(builder: ((context) => const LoginScreen())));
        },
        buttonName: 'Back to login',
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  void content(
      String contact, BuildContext context, TextEditingController controller) {
    if (contact.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter your email, phone, or username',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Color.fromARGB(255, 244, 21, 5),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
              'We have sent the link. Please check your ${controller.text}',
              style: const TextStyle(color: Colors.black),
            ),
            backgroundColor: Colors.white),
      );
    }
  }
}
