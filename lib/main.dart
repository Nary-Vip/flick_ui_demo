import 'package:flutter/material.dart';
import 'package:naresh_payment/views/payments/payments.dart';
import 'core/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Naresh Money',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const AddMoneyPage(),
    );
  }
}
