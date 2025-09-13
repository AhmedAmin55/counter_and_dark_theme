import 'package:flutter/material.dart';

class ContainerForCounter extends StatelessWidget {
  const ContainerForCounter({
    super.key,
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final GestureTapCallback onTap;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width * 0.13,
        height: height * 0.04,
        child: Card(
          color: Colors.white,
          child: Center(child: Icon(icon)),
        ),
      ),
    );
  }
}
