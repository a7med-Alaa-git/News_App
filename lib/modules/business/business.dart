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
        return  NewsItemListView(
          atricleModel: NewsCubit.get(context).businessArticlList,
          image: 'https://media.istockphoto.com/id/1270939616/photo/business-man-on-futuristic-network-city-technology-background.jpg?s=612x612&w=0&k=20&c=RD2nc0kZOey_58etyyYFxi8HxlXnb93WiLxVURsaWbo=',
        );
      },
    );
  }
}
