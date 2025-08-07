import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instagram_ui/Screens/loginScreen/login.dart';
import 'package:instagram_ui/Screens/mainScreens/Screens/mainScreen.dart';
import 'package:instagram_ui/Screens/mainScreens/homeScreen/homeScreen.dart';
import 'package:instagram_ui/widgets/uihelper.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController emailControlar = TextEditingController();
  TextEditingController passControlar = TextEditingController();
  TextEditingController nameControlar = TextEditingController();
  TextEditingController userControlar = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff000000),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 40,
            ),
            UiHelper.imageWidget(imageUrl: 'text.png'),
            const SizedBox(
              height: 15,
            ),
            UiHelper.customline(
                text: 'Sign up to see photos and videos', fontsize: 18),
            const SizedBox(
              height: 5,
            ),
            UiHelper.customline(text: 'from your friends', fontsize: 18),
            const SizedBox(
              height: 20,
            ),
            UiHelper.customButtons(
                callback: () {},
                buttonName: 'Log in with Facebook',
                color: const Color(0xff3797EF),
                icon: const Icon(
                  FontAwesomeIcons.facebook,
                  color: Colors.white,
                )),
            const SizedBox(
              height: 30,
            ),
            UiHelper.orDivider(),
            const SizedBox(
              height: 30,
            ),
            UiHelper.customText(
                controller: emailControlar,
                text: 'Mobile Number or Email',
                hind: false,
                textInputType: TextInputType.text),
            const SizedBox(
              height: 15,
            ),
            UiHelper.customText(
                controller: passControlar,
                text: 'Password',
                hind: true,
                textInputType: TextInputType.text),
            const SizedBox(
              height: 15,
            ),
            UiHelper.customText(
                controller: nameControlar,
                text: 'Full Name',
                hind: false,
                textInputType: TextInputType.text),
            const SizedBox(
              height: 15,
            ),
            UiHelper.customText(
                controller: userControlar,
                text: 'Username',
                hind: false,
                textInputType: TextInputType.text),
            const SizedBox(
              height: 30,
            ),
            UiHelper.customline(
                text: 'People who use our service may have uploaded',
                fontsize: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UiHelper.customline(
                    text: 'your contact information to Instagram.',
                    fontsize: 16),
                UiHelper.customline(
                    text: 'Learn More',
                    color: const Color(0xff3797EF),
                    fontsize: 18)
              ],
            ),
            const SizedBox(
              height: 40,
            ),
            UiHelper.customButtons(
                callback: () {
                  sign(
                      emailControlar.text,
                      passControlar.text,
                      nameControlar.text,
                      userControlar.text,
                      context,
                      emailControlar,
                      passControlar,
                      nameControlar,
                      userControlar);
                },
                buttonName: 'Sign Up'),
          ],
        ),
      ),
      floatingActionButton: UiHelper.customButtons(
          callback: () {
            Navigator.push(context,
                MaterialPageRoute(builder: ((context) => const LoginScreen())));
          },
          buttonName: 'Have an account? Log in',
          color: const Color(0xff3797EF)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  void sign(String email, String passW, String name, String user,
      BuildContext context, emilC, passWC, nameC, userC) {
    if (email.isEmpty && passW.isEmpty && name.isEmpty && user.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Please enter your Email or Phone, Password, Full Name and Username',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.red,
      ));
    } else if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Please enter Phone Number or Email',
            style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ));
    } else if (passW.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Please enter a Password',
            style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ));
    } else if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Please enter your Name',
            style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ));
    } else if (user.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Please enter Username',
            style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ));
    } else {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: ((context) => const HomeScreen())));
    }
  }
}
