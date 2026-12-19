import 'package:intl/intl.dart';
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
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 110,
              height: 110,

              child: Image.network(
                atricleModel.urlToImage ?? image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Image(
                  image: NetworkImage(
                    'https://img.magnific.com/free-vector/mass-media-design-concept_98292-7567.jpg?semt=ais_hybrid&w=740&q=80',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: SizedBox(
              height: 120,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      atricleModel.title,
                      style: TextStyle(
                        overflow: TextOverflow.ellipsis,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 3,
                    ),
                  ),
                  Text(
                    DateFormat.MMMMEEEEd().format(
                      DateTime.parse(atricleModel.publishedAt.toString()),
                    ),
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
