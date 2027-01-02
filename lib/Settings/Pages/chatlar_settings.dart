import 'package:flutter/material.dart';
import 'package:project2/Material/my_checkbox.dart';
import 'package:project2/Material/my_list_tile.dart';

class ChatlarSettings extends StatefulWidget {
  const new({super.key});

  @override
  State<ChatlarSettings> createState() => _ChatlarSettingsState();
}

class _ChatlarSettingsState extends State<ChatlarSettings> {
  bool _checkbox = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(15),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: InkWell(
                        child: Icon(Icons.chevron_left_rounded, size: 30),
                      ),
                    ),
                    Text(
                      'Chatlar',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
                const SizedBox(height: 15),
                Text(
                  'Ekran',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 5),
                Card(
                  clipBehavior: Clip.antiAlias,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  margin: EdgeInsets.zero,
                  color: Color(0xFF141416),
                  child: MyListTile(
                    title: 'garanky rejim',
                    onTap: () {},
                    icon: Icons.nightlight_round,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Settings chat',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 5),
                Card(
                  clipBehavior: Clip.antiAlias,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  margin: EdgeInsets.zero,
                  color: Color(0xFF141416),
                  child: Column(
                    children: [
                      MyListTile(
                        title: 'Awtomat save edyar alanson',
                        onTap: () {},
                        trailingIcon: Icons.chevron_right_rounded,


                      ),
                      MyCheckbox(
                        ontap: (value) {
                          setState(() {
                            _checkbox = value;
                          });
                        },
                        subtitle: 'Foto we Wideo',
                        title: 'Awtomat ugradyar we save edyar',
                        value: _checkbox,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Uprawlenya chat',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 5),
                Card(
                  clipBehavior: Clip.antiAlias,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  margin: EdgeInsets.zero,
                  color: Color(0xFF141416),
                  child: Column(
                    children: [
                      MyListTile(
                        title: 'Kone telefondan taze telefon gecimrek islarsinzimi',
                        onTap: () {},
                        icon: Icons.login_rounded,
                        trailingIcon: Icons.chevron_right_rounded,
                      ),
                      MyListTile(
                        title: 'Kone telefondan taze telefon gecimrek islarsinzimi',
                        onTap: () {},
                        icon: Icons.login_rounded,
                        trailingIcon: Icons.chevron_right_rounded,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
