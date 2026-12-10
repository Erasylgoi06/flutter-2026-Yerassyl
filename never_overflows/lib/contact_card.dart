import 'package:flutter/material.dart';

import 'contacts.dart';

class ContactCard extends StatelessWidget {
  const ContactCard({super.key, required this.contact});

  final Contact contact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    // Default order is avatar then badge. The optional demo reverses depth.
    const swapped = bool.fromEnvironment('STACK_SWAPPED');
    final avatar = CircleAvatar(child: Text(contact.initial));
    final badge = Positioned(
      right: -2,
      bottom: -2,
      child: Container(
        width: 20,
        height: 20,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colors.error,
          border: Border.all(color: colors.surface, width: 2),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            '${contact.unread}',
            style: theme.textTheme.labelSmall?.copyWith(color: colors.onError),
          ),
        ),
      ),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        // Record the actual RenderFlex pixel count here after the overflow exercise.
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                if (swapped && contact.unread > 0) badge,
                avatar,
                if (!swapped && contact.unread > 0) badge,
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(contact.name, style: theme.textTheme.titleMedium),
                  Text(contact.email, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
