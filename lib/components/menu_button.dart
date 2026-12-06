import 'package:flutter/material.dart';

class MenuButton extends StatelessWidget {
  final String image;
  final String name;
  final Function() onTap;

  const MenuButton({
    super.key,
    required this.image,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        children: [
          Image.asset(image, height: 60.0, width: 60.0),
          SizedBox(height: 5.0),
          Text(
            name,
            style: TextStyle(height: 1.3),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
