import 'package:flutter/material.dart';
import 'package:project2/Material/my_checkbox.dart';
import 'package:project2/Material/my_list_tile.dart';
import 'package:project2/Profil/profil.dart';
import 'package:project2/Settings/settings_page1.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  // bool _chekbox1 = false;
  // bool _chekbox2 = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Profil(),
          Card(
            color: Color(0xFF141416),
            clipBehavior: Clip.antiAlias,
            child: MyListTile(
              title: 'settings',
              icon: Icons.settings,
              trailingIcon: Icons.chevron_right_outlined,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SettingsPage1()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
// MyListTile(
//             title: 'title1 ',
//             icon: Icons.notifications_active_outlined,
//             trailingIcon: Icons.arrow_right,
//             onTap: () {},
//           ),
//           MyCheckbox(
//             ontap: (value) {
//               setState(() {
//                 _chekbox2 = value;
//               });
//             },
//             title: 'asdasd',
//             subtitle: 'data',
//             value: _chekbox2,
//           ),
//CheckboxListTile(
//   value: _chekbox1,

//   onChanged: (value) {
//     print(value);
//     setState(() {
//       _chekbox1 = value!;
//     });
//   },

//   title: Text('chek box'),
// ),

// SwitchListTile(
//   value: _chekbox2,
//   onChanged: (value) {
//     setState(() {
//       _chekbox2 = value!;
//     });
//   },
//   title: Text('switch'),
// ),

// RadioListTile(value: false),
