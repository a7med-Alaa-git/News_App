import 'package:material_ui/material_ui.dart';
import 'package:news_app/models/atricle_model.dart';
import 'package:news_app/shared/components/build_news_item.dart';

class NewsItemListView extends StatelessWidget {
  const new({super.key, required this.atricleModel, required this.image});
  final List<AtricleModel> atricleModel;
  final String image;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: ScrollPhysics.bouncing(),
      itemBuilder: (context, index) {
        return  NewsItem(atricleModel: atricleModel[index], image: image);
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
      itemCount: atricleModel.length,
    );
  }
}
