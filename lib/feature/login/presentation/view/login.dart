import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:storeapp/core/routes/app_routes.dart';
import 'package:storeapp/core/shared_pref.dart';

import '../../../../core/constant/images.dart';
import '../cubit/login_cubit.dart';
import '../widget/custom_button.dart';
import '../widget/custom_text_form_field.dart';
import '../widget/text_sign_up.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: BlocProvider(
        create: (context) => LoginCubit(Dio()),
        child: Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 16.0,
              ),
              child: BlocConsumer<LoginCubit, LoginStatus>(
                listener: (context, state) {
                  if (state is LoginSuccess) {
                    SharedPref.saveToken(
                      accesstoken: state.loginModel.accessToken,
                      refreshToken: state.loginModel.refreshToken,
                    );
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      Routes.home,
                      (route) => false,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Login successful!')),
                    );
                  } else if (state is LoginFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Login failed: ${state.errorMessage}'),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 100),
                        Image.asset(Images.logo, height: 250),
                        //image assest
                        Text(
                          'Welcome Back!',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 20),
                        CustomTextFormField(
                          label: 'Username',
                          controller: userNameController,
                          validation: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your username';
                            }

                            return null;
                          },
                        ),
                        SizedBox(height: 20),
                        CustomTextFormField(
                          label: 'Password',
                          controller: passwordController,
                          validation: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            if (value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }

                            return null;
                          },
                        ),
                        SizedBox(height: 20),
                        Align(
                          alignment: AlignmentDirectional.bottomEnd,
                          child: Text(
                            "Forget Your PassWord!",
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        state is LoginLoading
                            ? CircularProgressIndicator()
                            : CutomButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<LoginCubit>().login(
                                    name: userNameController.text,
                                    password: passwordController.text,
                                  );
                                }
                              },
                              text: 'Login',
                            ),
                        SizedBox(height: 10),
                        TextSignUp(),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
