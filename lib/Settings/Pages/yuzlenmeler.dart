import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:project2/Material/my_checkbox.dart';
import 'package:project2/Material/my_list_tile.dart';

class Yuzlenmeler extends StatefulWidget {
  const Yuzlenmeler({super.key});

  @override
  State<Yuzlenmeler> createState() => _YuzlenmelerState();
}

class _YuzlenmelerState extends State<Yuzlenmeler> {
  bool _chechkbox = false;
  bool _chechkbox2 = false;
  bool _chechkbox3 = false;
  bool _chechkbox4 = false;
  bool _chechkbox5 = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: InkWell(child: Icon(Icons.chevron_left_rounded)),
                    ),
                    Text(
                      'Yuzlenmeler',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    button(Icons.notifications_active, 'Hemesi', () {}),
                    SizedBox(width: 10),
                    button(Icons.messenger_rounded, 'Chat', () {}),
                    SizedBox(width: 10),
                    button(Icons.notifications_off, 'Yok', () {}),
                  ],
                ),
                const SizedBox(height: 15),
                Text(
                  'Jemi maglumat',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 5),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  margin: EdgeInsets.zero,
                  elevation: 0,
                  clipBehavior: Clip.antiAlias,
                  color: Color(0xFF141416),
                  child: Column(
                    children: [
                      MyListTile(
                        icon: Icons.call,
                        title: 'Janlar',
                        onTap: () {},
                        trailingIcon: Icons.chevron_right_rounded,
                      ),
                      MyListTile(
                        title: 'Doslaryn Jany',
                        onTap: () {},
                        icon: Icons.messenger_rounded,
                        trailingIcon: Icons.chevron_right_rounded,
                      ),
                      MyListTile(
                        icon: Icons.group,
                        title: 'Grupalaryn smslary',
                        onTap: () {},
                        trailingIcon: Icons.chevron_right_rounded,
                        subtitletext: 'Isledmek islardinizmi caty',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  'Funksiyalar',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 5),
                Card(
                  clipBehavior: Clip.antiAlias,
                  elevation: 0,
                  color: Color(0xFF141416),
                  margin: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      MyListTile(
                        title: 'Doslaryn aktiwlygy',
                        onTap: () {},
                        icon: Icons.group,
                        trailingIcon: Icons.chevron_right_rounded,
                      ),
                      MyListTile(
                        title: 'VoidClub',
                        onTap: () {},
                        icon: Icons.record_voice_over_outlined,
                        trailingIcon: Icons.chevron_right_rounded,
                      ),
                      MyListTile(
                        title: 'History',
                        onTap: () {},
                        icon: Icons.camera_alt_outlined,
                        trailingIcon: Icons.chevron_right_rounded,
                      ),
                      MyListTile(
                        title: 'Kanalyn maglumaty',
                        onTap: () {},
                        icon: Icons.save_alt_rounded,
                        trailingIcon: Icons.chevron_right_rounded,
                      ),
                      MyCheckbox(
                        ontap: (value) {
                          setState(() {
                            _chechkbox = value;
                          });
                        },
                        icon: Icons.insert_chart_outlined_rounded,
                        title: 'Trenda',
                        value: _chechkbox,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  'Programalar',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 5),
                Card(
                  clipBehavior: Clip.antiAlias,
                  elevation: 0,
                  color: Color(0xFF141416),
                  margin: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      MyCheckbox(
                        ontap: (value) {
                          setState(() {
                            _chechkbox2 = value;
                          });
                        },
                        icon: Icons.notifications,
                        title: 'Gelen smslar',
                        value: _chechkbox2,
                      ),
                      MyCheckbox(
                        ontap: (value) {
                          setState(() {
                            _chechkbox3 = value;
                          });
                        },
                        icon: Icons.phonelink_ring_outlined,
                        title: 'Wybrasiya telefony',
                        value: _chechkbox3,
                      ),
                      MyCheckbox(
                        ontap: (value) {
                          setState(() {
                            _chechkbox4 = value;
                          });
                        },
                        icon: Icons.volume_up_rounded,
                        title: 'Programan sesi',
                        value: _chechkbox4,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  'Beylekiler',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 5),
                Card(
                  clipBehavior: Clip.antiAlias,
                  elevation: 0,
                  color: Color(0xFF141416),
                  margin: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: MyCheckbox(
                    ontap: (value) {
                      setState(() {
                        _chechkbox5 = value;
                      });
                    },
                    title: 'Beyleki Akkaunt',
                    value: _chechkbox5,
                    icon: Icons.person_outline_rounded,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget button(IconData icon, String text, VoidCallback ontap) {
    return Expanded(
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        color: Color(0xFF141416),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: InkWell(
          onTap: ontap,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 18, horizontal: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Color(0xFFD4AF37), size: 26),
                SizedBox(height: 8),
                Text(
                  text,
                  style: TextStyle(color: Colors.white, fontSize: 16),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
