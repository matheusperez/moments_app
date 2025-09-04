import 'package:flutter/material.dart';
import 'package:gradient_borders/gradient_borders.dart';

class StoryAvatarWidget extends StatelessWidget {
  const StoryAvatarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 192, 82, 74),
        borderRadius: BorderRadius.circular(15),
        border: GradientBoxBorder(
          gradient: LinearGradient(colors: [
            theme.primaryColor,
            theme.secondaryHeaderColor,
          ]),
          width: 2,
        ),
      ),
      height: 50,
      width: 50,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: Colors.white,
            width: 2,
          ),
          image: DecorationImage(
            image: NetworkImage(
              'https://m.media-amazon.com/images/I/71Dl3Jp4DML._UF894,1000_QL80_.jpg',
            ),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
