import 'package:flutter/material.dart';

import '../../Reposnive/responsive.dart';
import '../../Utils/text_style.dart';


class AboutMe extends StatelessWidget {
  const AboutMe({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.isMobile(context) ? 40 : 80,
      ),
      child: Column(
        children: [
          Center(child: Text('About Me',
              style: AppTextStyle.heebo25Norwhite,
            maxLines: 1,
          )
          ),
          Text(
            "On a journey of lifelong learning, I'm currently pursuing a Diploma in Agriculture at Gazipur Technical College.\n"
            "Although my academic background is in Agriculture, I’m deeply passionate about software engineering. "
            "I specialize in Flutter development, Firebase, API integration, and modern UI design. "
            "With a keen eye for detail and a commitment to excellence, I strive to create seamless and engaging mobile application experiences.\n\n"
            "I’m eager to apply my skills, expand my knowledge, and grow as a professional in the software engineering world.\n\n"
            "Thank you for visiting my portfolio. Feel free to explore my projects, and don’t hesitate to reach out if you’d like to connect!",
            style: TextStyle(fontSize: Responsive.isMobile(context) ? 18 : 20),
            textAlign: TextAlign.justify,
          ),
        ],
      ),
    );
  }
}
