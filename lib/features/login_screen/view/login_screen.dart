import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/login_screen/cubit/login_cubit.dart';
import 'package:store_app/features/login_screen/cubit/login_state.dart';
import 'package:store_app/features/login_screen/widgets/custom_button.dart';
import 'package:store_app/features/login_screen/widgets/text_form_field.dart';

import '../../home_screen/view/home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: BlocProvider(
        create: (context) => LoginCubit(dio: Dio()),
        child: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if(state is LoginSuccess){

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => HomeScreen()),
              );              print('LoginSuccess 000000000000000000000000000000000000000000');
            }
            else if(state is LoginError){
              print('LoginError 000000000000000000000000000000000000000000');
              print(state.message.toString());

            }

            
          },
          builder: (context, state) {
            return Scaffold(
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/store.png', width: 100, height: 100),
                      SizedBox(height: 10),
                      CustomTextFormField(
                        controller: nameController,
                        hintText: 'enter your name',
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter some text';
                          }

                          return null;
                        },
                        autofillHints: const [AutofillHints.email],
                      ),
                      SizedBox(height: 10),
                      CustomTextFormField(
                        controller: passwordController,
                        hintText: 'enter your password',
                        keyboardType: TextInputType.visiblePassword,
                        obscureText: true,
                        autofillHints: const [AutofillHints.password],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter some text';
                          }
                          if (value.length < 8) {
                            return 'Must be more than 8 charater';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [Text('Forget password ?')],
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: state is LoginLoading
                            ? Center(child: CircularProgressIndicator())
                            : CustomButton(
                                text: 'Login',
                                onPressed: () {
                                  if (formKey.currentState!.validate()) {
                                    context.read<LoginCubit>().login(
                                      name: nameController.text,
                                      password: passwordController.text,
                                    );
                                  }
                                  
                                },
                                foregroundColor: Colors.white,
                              ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Text('do not have account?'),
                          Text(
                            ' Sign up',
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
