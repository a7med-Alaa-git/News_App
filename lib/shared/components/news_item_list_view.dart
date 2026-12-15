import 'package:material_ui/material_ui.dart';
import 'package:news_app/shared/components/build_news_item.dart';

class NewsItemListView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: ScrollPhysics.bouncing(),
      itemBuilder: (context, index) {
        return NewsItem();
      },
      separatorBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Container(
            height: 1,
            color: Colors.grey,
            width: double.infinity,
          ),
        );
      },
      itemCount: 10,
    );
  }
}
