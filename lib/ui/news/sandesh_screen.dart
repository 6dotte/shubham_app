import 'package:flutter/material.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/utils/palette.dart';
import 'package:shubham_app/widget/widget.dart';

class SandeshScreen extends StatefulWidget {
  const SandeshScreen({super.key});

  @override
  State<SandeshScreen> createState() => _SandeshScreenState();
}

class _SandeshScreenState extends State<SandeshScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Palette.lightGreen),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                    height: 130,
                    width: double.infinity,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          Assets.pngTest,
                          fit: BoxFit.cover,
                        ))),
                const ExpandableWidget(
                  content: "This is a very long description of something that you want to show only partially. Once the user taps 'See more', the full text will appear. Tapping 'See less' will collapse it again.",
                  maxLines: 1,
                )

              ],
            ),
          );
        },
        separatorBuilder: (context, index) {
          return const SizedBox(height: 10);
        },
        itemCount: 5);
  }
}
