import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instagram_ui/Screens/forgotPage/forgot.dart';
import 'package:instagram_ui/Screens/mainScreens/homeScreen/homeScreen.dart';
import 'package:instagram_ui/Screens/signupScreen/sign.dart';
import 'package:instagram_ui/widgets/uihelper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailControlar = TextEditingController();
  TextEditingController passControlar = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff000000),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.imageWidget(imageUrl: 'text.png'),
            const SizedBox(
              height: 50,
            ),
            UiHelper.customText(
                controller: emailControlar,
                text: 'Email, Phone, or Username',
                hind: false,
                textInputType: TextInputType.emailAddress),
            const SizedBox(
              height: 15,
            ),
            UiHelper.customText(
                controller: passControlar,
                text: 'Password',
                hind: true,
                textInputType: TextInputType.name),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                UiHelper.forgot(
                    callback: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: ((context) => const ForgotScreen())));
                    },
                    text: 'Forgot password?'),
                const SizedBox(
                  width: 42,
                )
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            UiHelper.customButtons(
                callback: () {
                  login(emailControlar.text, passControlar.text, context,
                      emailControlar, passControlar);
                },
                buttonName: 'Log in',
                color: const Color(0xff3797EF)),
            const SizedBox(
              height: 80,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  FontAwesomeIcons.facebook,
                  color: Color(0xff3797EF),
                  size: 28,
                ),
                UiHelper.forgot(
                    callback: () {},
                    text: 'Log in with Facebook',
                    fontWeight: FontWeight.bold,
                    fontsize: 16)
              ],
            ),
            const SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  'or',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                )
              ],
            ),
            const SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UiHelper.customline(
                    text: 'Don’t have an account? ', fontsize: 16),
                UiHelper.forgot(
                    callback: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: ((context) => const SignupScreen())));
                    },
                    text: 'Sign up.',
                    fontWeight: FontWeight.bold,
                    fontsize: 18)
              ],
            )
          ],
        ),
      ),
    );
  }

  void login(
      String email, String passW, BuildContext context, emailCtlr, passCtlr) {
    if (email.isEmpty && passW.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Please enter your Email, Phone, or Username and Password',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.red,
      ));
    } else if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Please enter your Email, Phone, or Username',
            style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ));
    } else if (passW.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Please enter Password',
            style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ));
    } else {
      Navigator.push(context,
          MaterialPageRoute(builder: ((context) => const HomeScreen())));
    }
  }
}
