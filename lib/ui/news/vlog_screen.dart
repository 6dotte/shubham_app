import 'package:flutter/material.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class VlogScreen extends StatefulWidget {
  const VlogScreen({super.key});

  @override
  State<VlogScreen> createState() => _VlogScreenState();
}

class _VlogScreenState extends State<VlogScreen> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFEFF9EC), // light green background
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Profile image
                CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 20,
                  backgroundImage: AssetImage(
                      Assets.pngAppLogo), // Replace with your logo path
                ),
                SizedBox(width: 10),
                // Name & time
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Texts(
                      'Shubham Fertilizer & Chemicals',
                      fontSize: 10,
                    ),
                    SizedBox(height: 4),
                    Texts(
                      '2 hours ago',
                      fontSize: 8,
                    ),

                  ],
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Post Text
            const Texts(
              'Quality Of Our Products, Speaks On Our Behalf\n#Organic Fertilizer',
                fontSize: 7,
                height: 1.4,
            ),

            const SizedBox(height: 12),

            // Post Image
            Image.asset(
              Assets.pngTest,
              fit: BoxFit.cover,
              height: 151,
              width: double.infinity,
            ),

            const SizedBox(height: 12),

            // Bottom: Reactions
            const Row(
              children: [
                Icon(Icons.thumb_up_alt_outlined, size: 20),
                SizedBox(width: 4),
                Texts('85',fontSize: 10),
              ],
            )
          ],
        ),
      ),
    );
  }
}
