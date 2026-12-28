import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class CarDetailBottom extends StatelessWidget {
  const CarDetailBottom({super.key, required this.onTap});
  final Function(int value) onTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 65,
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            button(Icons.chat_rounded, Colors.blue, 0, 1, () async {
              final Uri uri = Uri.parse('sms:+99361908091');
              await launchUrl(uri);
            }),
            const SizedBox(width: 8),
            button(Icons.favorite, Colors.red, 1, 1, () async {
              final Uri uri = Uri.parse('https://flutter.com');
              await launchUrl(uri);
            }),
            const SizedBox(width: 8),
            button(Icons.call, Colors.green, 2, 3, () async {
              final Uri uri = Uri.parse('tel:+99361908091');
              await launchUrl(uri);
            }),
          ],
        ),
      ),
    );
  }

  Widget button(
    IconData icon,
    Color color,
    int value,
    int flex,
    VoidCallback onTap2,
  ) {
    return Expanded(
      flex: flex,
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        //inkewl yagny oz parametr berya card yaly
        child: InkWell(
          onTap: onTap2,
          child: SizedBox.expand(child: Icon(icon, color: Colors.white)),
        ),
      ),
    );
  }
}
