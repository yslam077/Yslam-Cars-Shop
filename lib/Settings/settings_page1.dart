import 'package:flutter/material.dart';
import 'package:project2/Material/my_list_tile.dart';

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
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Card(
                  color: Color(0xFF141416),
                  clipBehavior: Clip.antiAlias,
                  child: Padding(
                    padding: EdgeInsets.all(15),
                    child: Column(
                      children: [
                        MyListTile(
                          title: 'Ýüzlenmeler',
                          onTap: () {},
                          trailingIcon: Icons.notifications_outlined,
                        ),
                        Divider(color: Colors.white),
                        MyListTile(
                          title: 'Funksiyalar',
                          onTap: () {},
                          trailingIcon: Icons.grid_view_rounded,
                        ),
                        Divider(color: Colors.white),
                        MyListTile(
                          title: 'Chat',
                          onTap: () {},
                          trailingIcon: Icons.chat_bubble,
                        ),
                        Divider(color: Colors.white),
                        MyListTile(
                          title: 'Maglumat saklayjy',
                          onTap: () {},
                          trailingIcon: Icons.pie_chart,
                        ),
                        Divider(color: Colors.white),
                        MyListTile(
                          title: 'Diller',
                          onTap: () {},
                          trailingIcon: Icons.language,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
