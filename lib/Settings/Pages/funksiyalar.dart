import 'package:flutter/material.dart';
import 'package:project2/Material/my_checkbox.dart';

class Funksiyalarw extends StatefulWidget {
  const new({super.key});

  @override
  State<Funksiyalarw> createState() => _FunksiyalarwState();
}

class _FunksiyalarwState extends State<Funksiyalarw> {
  bool _checkbox = false;
  bool _checkbox2 = false;
  bool _checkbox3 = false;
  bool _checkbox4 = false;
  bool _checkbox5 = false;
  bool _checkbox6 = false;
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
                      child: InkWell(
                        child: Icon(Icons.chevron_left_rounded, size: 30),
                      ),
                    ),
                    Text(
                      'Calt sazlamalar',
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
                  'Wkladkalar',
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
                      MyCheckbox(
                        ontap: (value) {
                          setState(() {
                            _checkbox = value;
                          });
                        },
                        subtitle: 'Howa gorkezmelimi',
                        title: 'Janlary gorkezmek',
                        value: _checkbox,
                      ),
                      MyCheckbox(
                        ontap: (value) {
                          setState(() {
                            _checkbox2 = value;
                          });
                        },
                        title: 'Gorkezmeli wkladka VoiceClub',
                        value: _checkbox2,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Planet',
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
                      MyCheckbox(
                        ontap: (value) {
                          setState(() {
                            _checkbox3 = value;
                          });
                        },
                        title: 'Planet',
                        value: _checkbox3,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Chat',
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
                      MyCheckbox(
                        ontap: (value) {
                          setState(() {
                            _checkbox4 = value;
                          });
                        },
                        title: 'Enter basyn ugradmak ucin',
                        value: _checkbox4,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Klawis Enter ugradmak sms',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.blueGrey,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Kontakt',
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
                      MyCheckbox(
                        ontap: (value) {
                          setState(() {
                            _checkbox5 = value;
                          });
                        },
                        title: 'Siz tanys hem bolup bilersiniz',
                        value: _checkbox5,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Yapanyzda son sizi gorip bilmezler',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.blueGrey,
                  ),
                ),
                Text(
                  'Kontakt',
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
                      MyCheckbox(
                        ontap: (value) {
                          setState(() {
                            _checkbox6 = value;
                          });
                        },
                        icon: Icons.music_note,
                        title: 'Melodiya jan gelyanler ucin',
                        value: _checkbox6,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Kontakt bul sesi esder siz jan edenizde son',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.blueGrey,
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
