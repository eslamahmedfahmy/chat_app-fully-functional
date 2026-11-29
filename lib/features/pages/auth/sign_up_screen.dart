import 'package:chat_app_fully_functional/api/apis.dart';
import 'package:chat_app_fully_functional/features/pages/auth/login_screen.dart';
import 'package:chat_app_fully_functional/utils/dialoges.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:form_field_validator/form_field_validator.dart';

class SignUPScreen extends StatefulWidget {
  const SignUPScreen({super.key});

  @override
  State<SignUPScreen> createState() => _SignUPScreenState();
}

class _SignUPScreenState extends State<SignUPScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController username = TextEditingController();
  TextEditingController phone = TextEditingController();

  bool isLoading = false;

  final _formKey = GlobalKey<FormState>();

  Future<void> signUp() async {
    final isValid = _formKey.currentState!.validate();

    if (isValid) {
      registerUser();
    } else {
    }
  }

  Future<void> registerUser() async {
    setState(() {
      isLoading = true;
    });
    try {
      FirebaseAuth.instance
          .createUserWithEmailAndPassword(
          email: email.text, password: password.text)
          .then((value) {
        if (!mounted) return;

        setState(() {
          isLoading = false;
        });

        Apis.createNewUser(
          id: FirebaseAuth.instance.currentUser!.uid,
          email: email.text,
          name: username.text,
        ).then((value) {
          if (!mounted) return;
          Dialogues.successDialogue(context, "Email Registered Successfully");
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (BuildContext context) => LoginScreen(),
            ),
                (route) => false,
          );
        });
      });
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      if (e.code == 'email-already-in-use') {
        setState(() {
          isLoading = false;
        });
        Dialogues.errorDialogue(
            context, "The account already exists for that email");
      }
    }
  }

  //Password validation
  String? passValidation(String? value) {
    if (value == null || value.isEmpty) {
      return " Password is required";
    } else if (value.length < 6) {
      return " Password must be  6 Characters";
    } else if (value.length > 15) {
      return " Password is too Long";
    } else {
      return null;
    }
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    username.dispose();
    phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff3c83f1),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 100,
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 24),
                child: Text(
                  "SIGN UP",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 32,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              margin: EdgeInsets.all(22),
              padding: EdgeInsets.all(22),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: username,
                          validator: RequiredValidator(
                              errorText: "Username is required").call,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                              floatingLabelBehavior:
                              FloatingLabelBehavior.always,
                              prefix: SizedBox(
                                width: 5,
                              ),
                              labelText: "Username",
                              hintText: "Enter name",
                              suffixIcon: Icon(Icons.person)),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                          controller: email,
                          validator: MultiValidator(
                            [
                              RequiredValidator(errorText: "Email is required"),
                              EmailValidator(errorText: "Not a valid Email"),
                            ],
                          ).call,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            prefix: SizedBox(
                              width: 5,
                            ),
                            labelText: "Email",
                            hintText: "Enter  email",
                            suffixIcon: Icon(Icons.email_outlined),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                          controller: password,
                          validator: passValidation,
                          obscureText: true,
                          decoration: InputDecoration(
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            prefix: SizedBox(
                              width: 5,
                            ),
                            labelText: "Password",
                            hintText: "Enter  password",
                            suffixIcon: Icon(Icons.lock_outline),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                          controller: phone,
                          validator: RequiredValidator(
                              errorText: "Number is required").call,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            prefix: SizedBox(
                              width: 5,
                            ),
                            labelText: "Phone no ",
                            hintText: "Enter phone no ",
                            suffixIcon: Icon(Icons.call),
                          ),
                        ),
                        SizedBox(height: 50),
                        isLoading
                            ? CircularProgressIndicator(
                          color: Color(0xFF4167b2),
                        )
                            : SizedBox(
                          width: double.infinity,
                          height: 46,
                          child: TextButton(
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white, shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(24)),
                              backgroundColor: Color(0xFF4167b2),
                            ),
                            onPressed: () {
                              signUp();
                            },
                            child: Text(
                              "SIGN UP",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => LoginScreen()));
                  },
                  child: Text(
                    "LOGIN",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}