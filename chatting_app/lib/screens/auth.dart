import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

final _firebase = FirebaseAuth.instance; // this will give access to an firebase object that will be created and managed behind the scenes by firebase

// here we will create a form and collect the user data

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AutheScreenState();
  }
}

class _AutheScreenState extends State<AuthScreen> {

  final _formKey = GlobalKey<FormState>(); // with this we will save the value given by user in form, this will be assigned as key to the form widget
  var _isLogIn = true;

  var _enteredEmail = '';
  var _enterdPassword = '';

  void _submit() async{
    // now we will need something to validate the form
    final isValid = _formKey.currentState!.validate(); // here ! says it will not b empty
    if(!isValid){
      return ;
    }
    
    _formKey.currentState!.save(); // it triggers a special function that can be assigned to all text form fields, assigned to 'onSaved' parameter
    try{
      if(_isLogIn ){
      // log user in 
        final userCredentials = await _firebase.signInWithEmailAndPassword(email: _enteredEmail, password: _enterdPassword);
        print(userCredentials);
      }else{
      // this method will return a future object which in then end will result to an user credential value, it will throw error if email already exist , etc
        final userCredentials = await _firebase.createUserWithEmailAndPassword(email: _enteredEmail, password: _enterdPassword); 
        // this method from the firebase will send a http request to firebase
        print(userCredentials);
      }

    } on FirebaseAuthException catch(error){
        if(error.code== 'email-already-in-use' ){
          //...
        } 
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.message?? 'Authentication Failed!')));
      } 
    }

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
                      key: _formKey,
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
                                // validating the input
                            validator: (value){
                              if(value==null || value.trim().isEmpty || !value.contains('@')){
                                return 'please enter a valid email address';
                              }
                              return null;
                            },
                            onSaved: (newValue) { 
                              _enteredEmail = newValue!;
                            },
                          ), // it will allow users to enter their email address

                          TextFormField(
                            decoration: const InputDecoration(
                              labelText: 'Password',
                            ),
                            keyboardType: TextInputType.text,
                            obscureText:
                                true, // it will hide the character as entered
                                validator: (value) {
                                  if(value==null || value.trim().length < 6){
                                    return 'Password must be atleast 6 characters long';
                                  }
                                  return null;
                                },
                                onSaved: (newValue) {
                                  _enterdPassword = newValue!;
                                },
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: _submit,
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
