import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_arch/injection_container.dart';
import 'package:flutter_clean_arch/presentation/home/home_page.dart';
import 'package:flutter_clean_arch/presentation/login/login_bloc/login_bloc.dart';
import 'package:flutter_clean_arch/presentation/login/login_bloc/login_event.dart';
import 'package:flutter_clean_arch/presentation/login/login_bloc/login_state.dart';

class LoginPage extends StatelessWidget {
  final email = TextEditingController();
  final pass = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginBloc(sl()),
      child: Scaffold(
        appBar: AppBar(title: Text('Login')),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: BlocConsumer<LoginBloc, LoginState>(
            listener: (context, state) {
              if (state is LoginSuccess) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HomePage(user: state.user),
                  ),
                );
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  TextField(controller: email, decoration: InputDecoration(hintText: 'Email')),
                  TextField(controller: pass, decoration: InputDecoration(hintText: 'Password')),
                  SizedBox(height: 20),
                  if (state is LoginLoading) CircularProgressIndicator(),
                  ElevatedButton(
                    onPressed: () {
                      context.read<LoginBloc>().add(LoginPressed(email.text, pass.text));
                    },
                    child: Text("Login"),
                  )
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
