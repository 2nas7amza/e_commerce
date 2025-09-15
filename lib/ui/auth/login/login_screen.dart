

import 'package:auto_size_text/auto_size_text.dart';
import 'package:e_commerce/cuibt/login_cuibt/login_state.dart';
import 'package:e_commerce/cuibt/login_cuibt/login_view_model.dart';
import 'package:e_commerce/model/request/login_model_request.dart';
import 'package:e_commerce/utils/dialog_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_routes.dart';
import '../../../utils/app_styles.dart';
import '../../../utils/custom_text_form_field.dart';
import '../../../utils/validators.dart';


class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController userNameController =
  TextEditingController(text: "anas125@gmail.com");
  TextEditingController passwordController =
  TextEditingController(text: "anas@123");
  var formKey = GlobalKey<FormState>();


  var viewModel=LoginViewModel();

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginViewModel,LoginState>(
      bloc: viewModel,
      listener: (BuildContext context, state) {
        if(state is LoginStateError){
          DialogUtils.showMessage(context: context, message: state.message);
        }else if(state is LoginStateSuccess) {
          Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.homeRoute, (route) => false,);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      top: 91, bottom: 87, left: 97, right: 97),
                  child: Image.asset(
                    AppAssets.appBarLeading,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AutoSizeText(
                        'Welcome Back To Route',
                        style: AppStyles.semi24White,
                        maxLines: 1,
                      ),
                      AutoSizeText(
                        'Please sign in with your mail',
                        style: AppStyles.light16White,
                        maxLines: 1,
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 40),
                        child: Form(
                          key: formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                "User Name",
                                style: AppStyles.medium18White,
                              ),
                              CustomTextField(
                                  keyboardType: TextInputType.text,
                                  hintText: "enter your name",
                                  hintStyle: AppStyles.light18HintText,
                                  controller: userNameController,
                                  validate: AppValidators.validateEmail),
                              Text(
                                "Password",
                                style: AppStyles.medium18White,
                              ),
                              CustomTextField(
                                keyboardType: TextInputType.visiblePassword,
                                hintText: "enter your password",
                                hintStyle: AppStyles.light18HintText,
                                controller: passwordController,
                                validate: AppValidators.validatePassword,
                                suffixIcon: IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.visibility_off)),
                              ),
                              SizedBox(height: 12,),
                              SizedBox(
                                width: double.infinity,
                                child: FloatingActionButton(onPressed: (){
                                  viewModel.login(
                                      loginRequest: LoginModelRequest(
                                        email: userNameController.text,
                                        password: passwordController.text,
                                      )
                                  );
                                }
                                ,child: Text("login"),
                                ),
                              ),
                              InkWell(
                                onTap: () {},
                                child: Text(
                                  'Forgot Password',
                                  style: AppStyles.regular18White,
                                  textAlign: TextAlign.end,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(top: 35),
                              ),
                              Padding(
                                  padding: EdgeInsets.only(top: 30),
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.pushReplacementNamed(
                                          context, AppRoutes.registerRoute);
                                    },
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            'Don’t have an account? Create Account',
                                            style: AppStyles.medium18White,
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ))
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
