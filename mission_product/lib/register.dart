import 'package:flutter/material.dart';
import 'apiservice.dart';
import 'login.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _usernamecontroller = TextEditingController();
  final TextEditingController _emailcontroller = TextEditingController();
  final TextEditingController _departmentcontroller = TextEditingController();
  final TextEditingController _titlecontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();
  final TextEditingController _agecontroller = TextEditingController();
  bool isload = false;
  void handleregister() async {
    setState(() {
      isload = true;
    });
    final res = await Apiservice.register(
      _usernamecontroller.text.trim(),
      _emailcontroller.text.trim(),
      _departmentcontroller.text.trim(),
      _titlecontroller.text.trim(),
      _passwordcontroller.text.trim(),
      int.parse(_agecontroller.text),
    );
    setState(() {
      isload = false;
    });
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: res ? Text("fol") : Text("Not fol")));
    if (res) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (context) => Login()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1F1A17),
      appBar: AppBar(
        title: Text(
          "Register",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(183, 0, 0, 0)
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFFEDE8D0),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: ConstrainedBox(constraints: BoxConstraints(
                maxHeight: 1200,
                maxWidth: 1200
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 500,
                      height: 500,
                      decoration: BoxDecoration(
                        color: Color(0xFFEDE8D0),
                        borderRadius: BorderRadius.circular(80)
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(80),
                        child: Stack(
                          alignment: AlignmentGeometry.center,
                          children: [
                            Icon(Icons.person,size: 450,color: Color.fromARGB(183, 0, 0, 0),)
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 90,),
                    TextField(
                      controller: _usernamecontroller,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'username',
                        prefixIcon: Icon(Icons.person)
                      ),
                    ),
                    const SizedBox(height: 30,),
                    TextField(
                      controller: _emailcontroller,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'email',
                        prefixIcon: Icon(Icons.email)
                      ),
                    ),
                    const SizedBox(height: 30,),
                    TextField(
                      controller: _departmentcontroller,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'department',
                        prefixIcon: Icon(Icons.apartment)
                      ),
                    ),
                    const SizedBox(height: 30,),
                    TextField(
                      controller: _titlecontroller,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'job title',
                        prefixIcon: Icon(Icons.work)
                      ),
                    ),
                    const SizedBox(height: 30,),
                    TextField(
                      controller: _passwordcontroller,
                      obscureText: true,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'password',
                        prefixIcon: Icon(Icons.password)
                      ),
                    ),
                    const SizedBox(height: 30,),
                    TextField(
                      controller: _agecontroller,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'age',
                        prefixIcon: Icon(Icons.calendar_month)
                      ),
                    ),
                    const SizedBox(height: 60,),
                    isload ? const CircularProgressIndicator()
                           : ElevatedButton(onPressed: handleregister, child: Text("Register")),
                    const SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Already Have An Account?  "),
                        TextButton(onPressed: (){Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=> Login()));}, child: Text("Login"))
                      ],
                    )
                  ],
                ),
              ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
