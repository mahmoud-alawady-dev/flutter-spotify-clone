import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_app/core/theme/app_pallete.dart';
import 'package:music_app/core/utils.dart';
import 'package:music_app/features/auth/view/pages/login_page.dart';
import 'package:music_app/features/auth/view/widgets/auth_gradient_button.dart';
import 'package:music_app/core/widgets/custom_field.dart';
import 'package:music_app/features/auth/viewmodel/auth_viewmodel.dart';

class SignupPage extends ConsumerStatefulWidget {
  const SignupPage({super.key});

  @override
  ConsumerState<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends ConsumerState<SignupPage> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLoading =
        ref.watch(authViewmodelProvider.select((value) => value.isLoading));
    ref.listen(
      authViewmodelProvider,
      (_, next) {
        next.when(
            data: (data) {
              if (data != null) {
                Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => LoginPage()));

                showSnackBar(
                    context, 'Accounted created successfuly! please login');
              }
            },
            error: (error, _) {
              print(error);
              showSnackBar(context, error.toString());
            },
            loading: () {});
      },
    );

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Sign Up.',
                  style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                CustomField(hint: 'Name', controller: nameController),
                const SizedBox(height: 15),
                CustomField(hint: 'Email', controller: emailController),
                const SizedBox(height: 15),
                CustomField(
                    hint: 'Password',
                    controller: passwordController,
                    obsecureText: true),
                const SizedBox(height: 20),
                AuthGradientButton(
                    text: 'Sign Up',
                    isLoading: isLoading,
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        ref.read(authViewmodelProvider.notifier).signUpUser(
                            name: nameController.text,
                            email: emailController.text,
                            password: passwordController.text);
                      }
                    }),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const LoginPage())),
                  child: RichText(
                    text: TextSpan(
                      text: 'Already have an account? ',
                      style: Theme.of(context).textTheme.titleMedium,
                      children: const [
                        TextSpan(
                            text: 'Sign in',
                            style: TextStyle(
                                color: Pallete.gradient2,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
