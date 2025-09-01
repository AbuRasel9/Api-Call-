import 'package:api_call/common/context_extension.dart';
import 'package:flutter/material.dart';

class PersonTitleWidget extends StatelessWidget {
  const PersonTitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme=context.theme;
    return    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "Hi Abu Rasel",
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Good Morning",
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        //person icon/ image
        ClipRRect(
          borderRadius: BorderRadius.circular(60),
          child: Image.network(
            "https://img.freepik.com/free-photo/young-bearded-man-with-striped-shirt_273609-5677.jpg",
            height: 40,
            width: 40,
            fit: BoxFit.fill,
          ),
        )


      ],
    )
    ;
  }
}
