
import 'package:e_commerce/cuibt/regeister_cuibt/register_state.dart';
import 'package:e_commerce/cuibt/regeister_cuibt/register_view_model.dart';
import 'package:e_commerce/model/request/register_model_request.dart';
import 'package:e_commerce/utils/dialog_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_routes.dart' show AppRoutes;
import '../../../utils/app_styles.dart';
import '../../../utils/custom_text_form_field.dart';
import '../../../utils/validators.dart';


class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController fullNameController =
      TextEditingController(text: "anas");
  TextEditingController phoneController =
      TextEditingController(text: "01278392691");
  TextEditingController mailController =
      TextEditingController(text: "anas17@gmail.com");
  TextEditingController passwordController =
      TextEditingController(text: "anas@17");
  TextEditingController rePasswordController =
      TextEditingController(text: "anas@17");
  var formKey = GlobalKey<FormState>();
 RegisterViewModel viewModel =RegisterViewModel();
  void register() async {
    if (formKey.currentState!.validate()) {
      //todo: signup
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterViewModel,RegisterState>(
      listener: (context, state) {
        if(state is RegisterStateError){
          DialogUtils.showMessage(context: context, message: state.message);
        }
        if(state is RegisterStateSuccess){
          Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.homeRoute, (route) => false,);
        }

      },
      bloc: viewModel,
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                    top: 91, bottom: 10, left: 97, right: 97),
                child: Image.asset(
                  AppAssets.appBarLeading,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 40),
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              "Full Name",
                              style: AppStyles.medium18White,
                            ),
                            CustomTextField(
                              keyboardType: TextInputType.name,
                              hintText: "enter your full name",
                              hintStyle: AppStyles.light18HintText,
                              controller: fullNameController,
                            ),
                            Text(
                              "Mobile Number",
                              style: AppStyles.medium18White,
                            ),
                            CustomTextField(
                                keyboardType: TextInputType.phone,
                                hintText: "enter your mobile number",
                                hintStyle: AppStyles.light18HintText,
                                controller: phoneController,
                               ),
                            Text(
                              "E-mail address",
                              style: AppStyles.medium18White,
                            ),
                            CustomTextField(
                                keyboardType: TextInputType.emailAddress,
                                hintText: "enter your email address",
                                hintStyle: AppStyles.light18HintText,
                                controller: mailController,
                             ),
                            Text(
                              "Password",
                              style: AppStyles.medium18White,
                            ),
                            CustomTextField(
                              keyboardType: TextInputType.visiblePassword,
                              hintText: "enter your password",
                              hintStyle: AppStyles.light18HintText,
                              controller: passwordController,
                            ),
                            Text(
                              "RePassword",
                              style: AppStyles.medium18White,
                            ),
                            CustomTextField(
                              keyboardType: TextInputType.visiblePassword,
                              hintText: "enter your password again",
                              hintStyle: AppStyles.light18HintText,
                              controller: rePasswordController,
                              validate: (value) {
                                return AppValidators.validateConfirmPassword(
                                    value, passwordController.text);
                              },
                            ),

                            SizedBox(height: 16,),

                            SizedBox(
                              width: double.infinity,
                              child: FloatingActionButton(
                                  onPressed: (){
                                    viewModel.register(registerModelRequest: RegisterModelRequest(
                                      name: fullNameController.text,
                                      email: mailController.text,
                                      phone: phoneController.text,
                                      password: passwordController.text,
                                      rePassword: rePasswordController.text
                                    ));
                                  },
                                child: Text('Sign In'),

                              ),
                            )
                            ,

                            Padding(
                              padding: EdgeInsets.only(top: 30, bottom: 30),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(context, AppRoutes.loginRoute);
                                },
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        textAlign: TextAlign.center,
                                        overflow: TextOverflow.ellipsis,
                                        'Already have an account? login',
                                        style: AppStyles.medium18White,
                                        maxLines: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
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
    );
  }
}

