import 'package:flutter/material.dart';
import 'package:project2/Material/my_list_tile.dart';
import 'package:project2/Settings/Pages/chatlar_settings.dart';
import 'package:project2/Settings/Pages/funksiyalar.dart';
import 'package:project2/Settings/Pages/yuzlenmeler.dart';

class SettingsPage1 extends StatefulWidget {
  const SettingsPage1({super.key});

  @override
  State<SettingsPage1> createState() => _SettingsPage1State();
}

class _SettingsPage1State extends State<SettingsPage1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8),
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
                      'Settings',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(top: 10, right: 10, left: 10),
                  child: Card(
                    color: Color(0xFF141416),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      children: [
                        MyListTile(
                          title: 'Ýüzlenmeler',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => Yuzlenmeler()),
                            );
                          },
                          icon: Icons.notifications_outlined,
                          trailingIcon: Icons.chevron_right_rounded,
                        ),
                        Divider(color: Colors.white),
                        MyListTile(
                          title: 'Funksiyalar',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => Funksiyalarw()),
                            );
                          },
                          icon: Icons.grid_view_rounded,
                          trailingIcon: Icons.chevron_right_rounded,
                        ),
                        Divider(color: Colors.white),
                        MyListTile(
                          title: 'Chat',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ChatlarSettings(),
                              ),
                            );
                          },
                          icon: Icons.chat_bubble,
                          trailingIcon: Icons.chevron_right_rounded,
                        ),
                        Divider(color: Colors.white),
                        MyListTile(
                          title: 'Maglumat saklayjy',
                          onTap: () {},
                          icon: Icons.pie_chart,
                          trailingIcon: Icons.chevron_right_rounded,
                        ),
                        Divider(color: Colors.white),
                        MyListTile(
                          title: 'Diller',
                          onTap: () {},
                          icon: Icons.language,
                          trailingIcon: Icons.chevron_right_rounded,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Card(
                    color: Color(0xFF141416),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      children: [
                        MyListTile(
                          title: 'Akkaund Goragy',
                          onTap: () {},
                          icon: Icons.security,
                          trailingIcon: Icons.chevron_right_rounded,
                        ),
                        MyListTile(
                          title: 'Ulgamlar ulandyryjy',
                          onTap: () {},
                          icon: Icons.phone_android_rounded,
                          trailingIcon: Icons.chevron_right_rounded,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(10),
                  child: Card(
                    color: Color(0xFF141416),
                    clipBehavior: Clip.antiAlias,
                    child: MyListTile(
                      title: 'Biz hakda',
                      onTap: () {},
                      icon: Icons.info_outline,
                      trailingIcon: Icons.chevron_right_rounded,
                    ),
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
