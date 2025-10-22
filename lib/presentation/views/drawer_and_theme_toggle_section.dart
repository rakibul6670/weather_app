import 'package:flutter/material.dart';

class DrawerAndThemeToggleSection extends StatelessWidget {
  const DrawerAndThemeToggleSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: 30,
          width: 30,
          decoration: BoxDecoration(
            color: Color(0xff04132B),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.drag_indicator,
            color: Colors.white,
          ),
        ),

        Container(
          height: 30,
          width: 120,
          decoration: BoxDecoration(
            color: Color(0xff04132B),
            borderRadius: BorderRadius.circular(15),
            // shape: BoxShape.circle,
          ),
          child: Icon(Icons.sunny),
        ),
      ],
    );
  }
}