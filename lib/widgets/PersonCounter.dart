import 'package:flutter/material.dart';

class PersonCounter extends StatelessWidget {
  final int personCount;
  final ThemeData theme;
  final VoidCallback onIncrementPerson;
  final VoidCallback onDecrementPerson;

  const PersonCounter({
    super.key,
    required this.personCount,
    required this.theme,
    required this.onIncrementPerson,
    required this.onDecrementPerson,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        Text(
          'Split',
          style: theme.textTheme.labelLarge,
        ),

        Row(
          children: [

            IconButton(
              onPressed: onDecrementPerson,
              icon: Icon(Icons.remove, color: theme.colorScheme.primary,),
            ),

            Text(
              '$personCount',
              style: theme.textTheme.labelLarge,
            ),

            IconButton(
              onPressed: onIncrementPerson,
              icon: Icon(Icons.add, color: theme.colorScheme.primary,),
            ),

          ],
        )
      ],
    );
  }
}
