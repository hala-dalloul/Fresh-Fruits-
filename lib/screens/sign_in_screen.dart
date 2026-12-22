import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fresh_fruits_assignment/constants/app_icons.dart';
import 'package:fresh_fruits_assignment/constants/app_theme.dart';
import 'package:fresh_fruits_assignment/screens/home_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  IconData _icon = AppIcons.key_off_icon;
  bool _obscureText = true;
  TextEditingController _email = TextEditingController(),
      _password = TextEditingController();
  @override
  void dispose() {
    // TODO: implement dispose
    _email.dispose();
    _password.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            Image.asset(
              'assets/images/sign_in.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.55,
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * 0.5,
              right: 0,
              left: 0,
              bottom: 0,

              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.background,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(20),
                    topLeft: Radius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 24, right: 24, top: 24),
                  child: SingleChildScrollView(
                    child: Column(
                      spacing: 20,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Create your Account',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  _email.clear();
                                  _password.clear();
                                });
                              },
                              icon: Icon(
                                Icons.cancel,
                                size: 30,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        TextFormField(
                          controller: _email,
                          decoration: InputDecoration(
                            hintText: 'example@gmail.com',
                          ),
                        ),
                        TextFormField(
                          controller: _password,
                          keyboardType: TextInputType.visiblePassword,
                          decoration: InputDecoration(
                            hintText: '********',
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _icon = _icon == Icons.visibility_off
                                      ? AppIcons.key_on_icon
                                      : AppIcons.key_off_icon;
                                  _obscureText = !_obscureText;
                                });
                              },
                              icon: Icon(_icon),
                            ),
                          ),
                          obscureText: _obscureText,
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text('Forget your password?'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if(!_email.text.isEmpty && _password.text.length >= 6){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                            }else{
                              print('error');
                              print(_email.text.isEmpty);
                            }
                          },
                          child: Text(
                            'SIGN IN',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
