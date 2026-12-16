import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/api/api_consumer.dart';
import 'package:news_app/core/api/end_point.dart';
import 'package:news_app/core/error/exceptioms.dart';
import 'package:news_app/modules/business/business.dart';
import 'package:news_app/modules/general/general.dart';
import 'package:news_app/modules/science/science.dart';
import 'package:news_app/modules/sports/sports.dart';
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
  List<dynamic> business = [];
  void getData() async {
    emit(GetDataLoadingState());
    try {
      final respons = await api.get(
        EndPoint.topHeadLines,
        queryParametiers: {
          ApiKeys.searchKey: ApiKeys.businessKey,
          ApiKeys.apiKey: ApiKeys.apiKeyValue,
        },
      );
      business = respons['articles'];
      print(business[0]['title']);
      emit(GetDataSuccessState());
    } on ServerException catch (e) {
      emit(GetDataFailureState(errorMessage: e.errorModel.message));
    }
  }
}
