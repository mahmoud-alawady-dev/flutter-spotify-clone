import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_app/core/theme/app_pallete.dart';
import 'package:music_app/core/utils.dart';
import 'package:music_app/features/auth/view/pages/signup_page.dart';
import 'package:music_app/features/auth/view/widgets/auth_gradient_button.dart';
import 'package:music_app/core/widgets/custom_field.dart';
import 'package:music_app/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:music_app/features/home/view/pages/home_page.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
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
                    MaterialPageRoute(builder: (context) => const HomePage()));
              }
            },
            error: (error, _) {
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
                  'Sign In.',
                  style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                CustomField(hint: 'Email', controller: emailController),
                const SizedBox(height: 15),
                CustomField(
                    hint: 'Password',
                    controller: passwordController,
                    obsecureText: true),
                const SizedBox(height: 20),
                AuthGradientButton(
                    isLoading: isLoading,
                    text: 'Sign In',
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        ref.read(authViewmodelProvider.notifier).loginUser(
                            email: emailController.text,
                            password: passwordController.text);
                      }
                    }),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const SignupPage())),
                  child: RichText(
                    text: TextSpan(
                      text: 'Don\'t have an account? ',
                      style: Theme.of(context).textTheme.titleMedium,
                      children: const [
                        TextSpan(
                            text: 'Sign Up',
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
