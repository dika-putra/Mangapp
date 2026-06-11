import 'package:flutter/material.dart';
import 'package:mangapp/features/about/about_page.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      title: Text(
        'Welcome, Maguire',
        style: Theme.of(context)
            .textTheme
            .headline6
            ?.copyWith(color: Colors.black87),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.search,
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.notifications_outlined,
          ),
        ),
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AboutPage(),
              ),
            );
          },
          icon: const Icon(
            Icons.person_outline,
          ),
        ),
      ],
    );
  }
}
