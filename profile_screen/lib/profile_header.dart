import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.name,
    required this.university,
  });

  final String name;
  final String university;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          ClipOval(
            child: Image.asset(
              'assets/images/profile.jpg',
              width: 108,
              height: 108,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 6),
            child: Text(
              name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'ABeeZee',
                fontSize: 24,
                color: colors.primary,
              ),
            ),
          ),
          Text(university, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
