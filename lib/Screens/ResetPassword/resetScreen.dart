import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instagram_ui/Screens/loginScreen/login.dart';
import 'package:instagram_ui/Screens/signupScreen/sign.dart';
import 'package:instagram_ui/widgets/uihelper.dart';

class ResetScreen extends StatefulWidget {
  const ResetScreen({super.key});

  @override
  State<ResetScreen> createState() => _ResetScreenState();
}

class _ResetScreenState extends State<ResetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: const Color(0xff000000),
      appBar: AppBar(
        backgroundColor: const Color(0xff121212),
        leadingWidth: 180,
        leading: SizedBox(
          width: 180,
          child: Row(
            children: const [
              SizedBox(width: 10),
              Icon(
                FontAwesomeIcons.instagram,
                color: Colors.white,
                size: 40,
              ),
              SizedBox(width: 10),
              Flexible(
                child: Text(
                  'Help Center',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 30,
          ),
          Row(
            children: [
              const SizedBox(
                width: 20,
              ),
              UiHelper.customline(
                  text: "I Can't Log In",
                  fontsize: 22,
                  fontWeight: FontWeight.bold),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          const Divider(
            color: Colors.grey,
            thickness: 1,
          ),
          const SizedBox(
            height: 60,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UiHelper.customline(
                  text:
                      'You can visit this page on your desktop or mobile\n browser  to try to recover your account.',
                  fontsize: 18)
            ],
          ),
          const SizedBox(
            height: 60,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                UiHelper.customline(
                    text: 'Username and Password Troubleshooting',
                    fontsize: 22,
                    fontWeight: FontWeight.w700)
              ],
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          Column(
            children: [
              Row(
                children: [
                  const SizedBox(
                    width: 15,
                  ),
                  UiHelper.customline(
                      text: "1- On the login screen, click Forgotten password?",
                      fontsize: 16)
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 15,
                  ),
                  UiHelper.customline(
                      text:
                          "2- Enter username, email address or phone number,\n click Send login link.",
                      fontsize: 16)
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 15,
                  ),
                  UiHelper.customline(
                      text:
                          "3- A link will be sent to either your email address \n or phone number to help reset your password.",
                      fontsize: 16)
                ],
              )
            ],
          ),
          const SizedBox(
            height: 80,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UiHelper.forgot(
                  callback: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: ((context) => const SignupScreen())));
                  },
                  text: 'Create new account',
                  fontWeight: FontWeight.w600,
                  fontsize: 18)
            ],
          )
        ],
      ),
      floatingActionButton: UiHelper.customButtons(
          callback: () {
            Navigator.push(context,
                MaterialPageRoute(builder: ((context) => const LoginScreen())));
          },
          buttonName: 'Back to login'),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
