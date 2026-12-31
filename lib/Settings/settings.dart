import 'package:flutter/material.dart';
import 'package:project2/Material/my_checkbox.dart';
import 'package:project2/Material/my_list_tile.dart';

class Settings extends StatefulWidget {
  const new({super.key});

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

          MyListTile(
            title: 'title1 ',
            icon: Icons.notifications_active_outlined,
            trailingIcon: Icons.arrow_right,
            onTap: () {},
            image: 'assets/maybah.webp',
          ),

          MyListTile(
            title: 'title1 ',
            icon: Icons.notifications_active_outlined,
            trailingIcon: Icons.arrow_right,
            onTap: () {},
          ),

          MyListTile(
            title: 'title1 ',
            icon: Icons.notifications_active_outlined,
            trailingIcon: Icons.arrow_right,
            onTap: () {},
          ),
          MyListTile(
            title: 'title1 ',
            icon: Icons.notifications_active_outlined,
            trailingIcon: Icons.arrow_right,
            onTap: () {},
          ),
          MyListTile(
            title: 'title1 ',
            icon: Icons.notifications_active_outlined,
            trailingIcon: Icons.arrow_right,
            onTap: () {},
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
