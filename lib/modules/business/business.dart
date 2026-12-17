import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/shared/components/news_item_list_view.dart';
import 'package:news_app/shared/cubit/cubit.dart';
import 'package:news_app/shared/cubit/states.dart';

class BusinessNews extends StatelessWidget {
  const BusinessNews({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewsCubit, NewsStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return NewsItemListView(
          atricleModel: NewsCubit.get(context).businessArticlList,
          image: 'https://static.vecteezy.com/system/resources/thumbnails/072/981/516/small/reaching-financial-heights-business-executive-surveying-data-driven-cityscape-photo.jpeg',
        );
      },
    );
  }
}
