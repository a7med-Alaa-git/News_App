import 'package:material_ui/material_ui.dart';
import 'package:news_app/models/atricle_model.dart';

class NewsItem extends StatelessWidget {
  const new({super.key, required this.atricleModel, required this.image});
  final AtricleModel atricleModel;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(atricleModel.urlToImage ?? image),
              ),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: SizedBox(
              height: 120,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      atricleModel.title,
                      style: TextStyle(
                        overflow: TextOverflow.ellipsis,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 3,
                    ),
                  ),
                  Text(
                    atricleModel.publishedAt,
                    style: TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
