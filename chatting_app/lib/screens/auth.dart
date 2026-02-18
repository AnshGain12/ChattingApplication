import 'package:flutter/material.dart';

// here we will create a form and collect the user data

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AutheScreenState();
  }
}

class _AutheScreenState extends State<AuthScreen> {
  var _isLogIn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      // with center it will take all the width and height of the screen
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.only(
                  top: 30,
                  bottom: 20,
                  left: 20,
                  right: 30,
                ),
                width: 200,
                child: Image.asset('assets/images/chat.png'),
              ),
              // actual form starts now
              Card(
                margin: EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Form(
                      child: Column(
                        mainAxisSize: MainAxisSize
                            .min, // now the items in it will take the min size that it will need
                        children: [
                          TextFormField(
                            decoration: const InputDecoration(
                              labelText: 'Email',
                            ),
                            keyboardType: TextInputType.emailAddress,
                            autocorrect: false,
                            textCapitalization: TextCapitalization
                                .none, // it ensure that email will not get capitalized
                          ), // it will allow users to enter their email address

                          TextFormField(
                            decoration: const InputDecoration(
                              labelText: 'Password',
                            ),
                            keyboardType: TextInputType.text,
                            obscureText:
                                true, // it will hide the character as entered
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.primaryContainer,
                            ),
                            child: Text(_isLogIn ? 'Login' : 'Sign up'),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _isLogIn = !_isLogIn;
                              });
                            },
                            child: Text(
                              _isLogIn
                                  ? 'create an account'
                                  : 'I have already an account',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ), // column will hold the actual inputs
        ), // it will make sure that even if the keyboard is open then also all the item will be reachable
      ),
    );
  }
}
