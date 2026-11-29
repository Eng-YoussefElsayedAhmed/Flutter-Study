import 'package:flutter/material.dart';
import 'package:flutter_task_3_api_integrated_login_and_dashboard_showing_products/apiservice.dart';
import 'home.dart';
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _usernamecontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();
  bool isload = false;
  void handlelogin() async {
    setState(() {
      isload = true;
    });
    final res = await Apiservice.login(
      _usernamecontroller.text,
      _passwordcontroller.text,
    );
    setState(() {
      isload = false;
    });
    if (!mounted) return;
    if (res) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (context) => Home()));
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: res ? Text('done') : Text('not done'),
        backgroundColor: res ? Colors.green : Colors.red,
      ),
    );
  }

  @override
  void dispose() {
    _usernamecontroller.dispose();
    _passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login Page'), centerTitle: true),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: 800, maxWidth: 800),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.lightBlue,
                ),
                child: ClipRRect(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(Icons.person, color: Colors.white, size: 100),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 50),
              TextField(
                controller: _usernamecontroller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'username',
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _passwordcontroller,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'password',
                  prefixIcon: Icon(Icons.password),
                ),
              ),
              const SizedBox(height: 35),
              ElevatedButton(onPressed: handlelogin, child: Text('Login')),
            ],
          ),
        ),
      ),
    );
  }
}