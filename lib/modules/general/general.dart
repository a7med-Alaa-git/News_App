import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/shared/components/news_item_list_view.dart';
import 'package:news_app/shared/cubit/cubit.dart';
import 'package:news_app/shared/cubit/states.dart';

class GeneralNews extends StatelessWidget {
  const GeneralNews({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewsCubit, NewsStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return NewsItemListView(
          atricleModel: NewsCubit.get(context).generalArticlList,
          image: 'https://img.magnific.com/free-vector/mass-media-design-concept_98292-7567.jpg?semt=ais_hybrid&w=740&q=80',
        );
      },
    );
  }
}
