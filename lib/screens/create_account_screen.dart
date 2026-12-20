import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fresh_fruits_assignment/constants/app_icons.dart';
import 'package:fresh_fruits_assignment/constants/app_theme.dart';
import 'package:fresh_fruits_assignment/screens/home_screen.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  IconData _icon = AppIcons.key_off_icon;
  bool _obscureText =true;
  TextEditingController _first_name = TextEditingController(),
      _last_name = TextEditingController(),_email = TextEditingController(),
      _password = TextEditingController();
  @override
  void dispose() {
    // TODO: implement dispose
    _first_name.dispose();
    _last_name.dispose();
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
              'assets/images/Group 7.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.45,
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * 0.35,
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
                                _first_name.clear();
                                _last_name.clear();
                                _email.clear();
                                _password.clear();
                              },
                              icon: Icon(
                                Icons.cancel,
                                size: 30,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(right: 20),
                                child: TextFormField(
                                  controller: _first_name,
                                  decoration: InputDecoration(
                                    hintText: 'first-name',
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: TextFormField(
                                controller: _last_name,
                                decoration: InputDecoration(
                                  hintText: 'last-name',
                                ),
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
                                  _icon = _icon == AppIcons.key_off_icon ? AppIcons.key_on_icon : AppIcons.key_off_icon;
                                  _obscureText =!_obscureText;
                                });
                              },
                              icon: Icon(_icon),
                            ),
                          ),
                          obscureText: _obscureText,
                        ),

                        Text.rich(
                          TextSpan(
                            text: 'By tapping Sign up you accept all\n',
                            style: const TextStyle(
                              color: Colors.black87,
                              fontSize: 14,
                              height: 1.5,
                            ),
                            children: [
                              TextSpan(
                                text: 'terms',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    print('terms');
                                  },
                              ),
                              const TextSpan(text: ' and '),
                              TextSpan(
                                text: 'condition',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                  print('condictions');
                                  },
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if(_first_name.text.length > 1 &&_last_name.text.length>1 &&_email.text.isEmpty && _password.text.length >= 6){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
                            }
                          },
                          child: Text(
                            'CREATE ACCOUNT',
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
