import 'package:flutter/material.dart';

class ChatlarSettings extends StatefulWidget {
  const new({super.key});

  @override
  State<ChatlarSettings> createState() => _ChatlarSettingsState();
}

class _ChatlarSettingsState extends State<ChatlarSettings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(15),child: Column(
          
        ),),
      )),
    );
  }
}