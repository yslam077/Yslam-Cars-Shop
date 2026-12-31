import 'package:flutter/material.dart';

class Profil extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 105,
      child: Card(
        color: Color(0xFF141416),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: EdgeInsets.all(15),
          child: ListTile(
            leading: CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage('assets/lexus.jfif'),
            ),
            title: Text(
              'Yslam_077',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.2,
              ),
            ),
            subtitle: Text(
              'Ulgamda',
              style: TextStyle(color: Color(0xFFB5A98A), fontSize: 13),
            ),
            trailing: Icon(
              Icons.chevron_right_rounded,
              size: 24,
              color: Color(0xFFD4AF37),
            ),
          ),
        ),
      ),
    );
  }
}
