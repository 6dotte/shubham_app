import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/provider/news_provider/news_provider.dart';
import 'package:shubham_app/utils/palette.dart';
import 'package:shubham_app/widget/widget.dart';

class SandeshScreen extends StatefulWidget {
  const SandeshScreen({super.key});

  @override
  State<SandeshScreen> createState() => _SandeshScreenState();
}

class _SandeshScreenState extends State<SandeshScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NewsProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<NewsProvider>(
      builder: (_, np, __) {
        if (np.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (np.error != null) {
          return Center(child: Text(np.error!));
        }
        if (np.items.isEmpty) {
          return const Center(child: Text('No news found'));
        }

        return ListView.separated(
          shrinkWrap: true,
          physics: const ScrollPhysics(),
          itemBuilder: (context, index) {
            final item = np.items[index];
            return Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Palette.lightGreen,
              ),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    height: 130,
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        item.image!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  ExpandableWidget(
                    content: item.description ?? '',
                    maxLines: 1,
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (context, index) {
            return const SizedBox(height: 10);
          },
          itemCount: np.items.length,
        );
      },
    );
  }
}
