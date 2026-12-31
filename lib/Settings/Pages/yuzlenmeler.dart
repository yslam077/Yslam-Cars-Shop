import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:project2/Material/my_list_tile.dart';

class Yuzlenmeler extends StatelessWidget {
  const Yuzlenmeler({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Calt sazlamalar',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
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
