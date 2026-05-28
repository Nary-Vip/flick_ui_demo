import 'package:flutter/material.dart';
import 'package:naresh_payment/views/widgets/header_icon_button.dart';

class AddMoneyPage extends StatefulWidget {
  const AddMoneyPage({super.key});

  @override
  State<AddMoneyPage> createState() => _AddMoneyPageState();
}

class _AddMoneyPageState extends State<AddMoneyPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          HeaderIconButton(icon: Icons.arrow_back_ios_new, onTap: () {}),
          HeaderIconButton(icon: Icons.settings_outlined, onTap: () {}),
        ],
      ),
    );
  }
}
