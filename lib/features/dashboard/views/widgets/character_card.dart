import 'package:aira/common/common.dart';
import 'package:material_ui/material_ui.dart';

class CharacterCard extends StatelessWidget {
  const new({required this.image, required this.name, super.key});

  final String image;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: InternetImage(imageUrl: image, size: 65),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: context.isDarkMode ? Colors.black87 : Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
