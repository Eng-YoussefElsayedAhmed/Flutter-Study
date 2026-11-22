import 'package:flutter/material.dart';
import 'package:flutter_task_2_auth_flow_login_and_register_with_a_dashboard/product.dart';

class DashboardPage extends StatelessWidget {
  final String username;
  const DashboardPage({required this.username,super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Welcome $username'), centerTitle: true),
      body: ProductShow(),
    );
  }
}
