import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/api/api_consumer.dart';
import 'package:news_app/modules/business/business.dart';
import 'package:news_app/modules/general/general.dart';
import 'package:news_app/modules/science/business.dart';
import 'package:news_app/modules/sports/business.dart';
import 'package:news_app/shared/cubit/states.dart';

class NewsCubit extends Cubit<NewsStates> {
  NewsCubit({required this.api}) : super(NewsInitialState());
  final ApiConsumer api;

  static NewsCubit get(BuildContext context) => BlocProvider.of(context);

  List<BottomNavigationBarItem> bottomNavigationBarItem = [
    BottomNavigationBarItem(
      icon: Icon(Icons.newspaper_rounded),
      label: 'General',
    ),
    BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Business'),
    BottomNavigationBarItem(icon: Icon(Icons.science), label: 'Science'),
    BottomNavigationBarItem(icon: Icon(Icons.sports), label: 'Sports'),
  ];

  int currentIndex = 0;
  void changeBottomNavBar(int index) {
    currentIndex = index;
    emit(ChangeBottomNavBarState());
  }

  List<Widget> screens = [
    GeneralNews(),
    BusinessNews(),
    ScienceNews(),
    SportsNews(),
  ];
}
