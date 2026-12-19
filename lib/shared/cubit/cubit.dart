import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/api/api_consumer.dart';
import 'package:news_app/core/api/end_point.dart';
import 'package:news_app/core/error/exceptioms.dart';
import 'package:news_app/models/atricle_model.dart';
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
    if (index == 1) {
      getBusinessData();
    } else if (index == 2) {
      getScienceData();
    } else if (index == 3) {
      getSportsData();
    }
    emit(ChangeBottomNavBarState());
  }

  List<AtricleModel> sportsArticlList = [];
  List<AtricleModel> scienceArticlList = [];
  List<AtricleModel> generalArticlList = [];
  List<AtricleModel> businessArticlList = [];

  List<Widget> screens = [
    GeneralNews(),
    BusinessNews(),
    ScienceNews(),
    SportsNews(),
  ];

  void getBusinessData() async {
    emit(GetBusinessDataLoadingState());
    try {
      final response = await api.get(
        EndPoint.topHeadLines,
        queryParametiers: {
          ApiKeys.categoryKey: ApiKeys.businessKey,
          ApiKeys.apiKey: ApiKeys.apiKeyValue,
        },
      );
      List<dynamic> articles = response['articles'];

      for (var article in articles) {
        AtricleModel atricleModel = AtricleModel.fromJson(article);
        businessArticlList.add(atricleModel);
      }
      emit(GetBusinessDataSuccessState());
    } on ServerException catch (e) {
      emit(GetBusinessDataFailureState(errorMessage: e.errorModel.message));
    }
  }

  void getGeneralData() async {
    emit(GetGeneralDataLoadingState());
    try {
      final response = await api.get(
        EndPoint.topHeadLines,
        queryParametiers: {
          ApiKeys.categoryKey: ApiKeys.generalKey,
          ApiKeys.apiKey: ApiKeys.apiKeyValue,
        },
      );
      List<dynamic> articles = response['articles'];

      for (var article in articles) {
        AtricleModel atricleModel = AtricleModel.fromJson(article);
        generalArticlList.add(atricleModel);
      }
      emit(GetGeneralDataSuccessState());
    } on ServerException catch (e) {
      emit(GetGeneralDataFailureState(errorMessage: e.errorModel.message));
    }
  }

  void getSportsData() async {
    emit(GetSportsDataLoadingState());
    try {
      final response = await api.get(
        EndPoint.topHeadLines,
        queryParametiers: {
          ApiKeys.categoryKey: ApiKeys.sportsKey,
          ApiKeys.apiKey: ApiKeys.apiKeyValue,
        },
      );
      List<dynamic> articles = response['articles'];

      for (var article in articles) {
        AtricleModel atricleModel = AtricleModel.fromJson(article);
        sportsArticlList.add(atricleModel);
      }
      emit(GetSportsDataSuccessState());
    } on ServerException catch (e) {
      emit(GetSportsDataFailureState(errorMessage: e.errorModel.message));
    }
  }

  void getScienceData() async {
    emit(GetScienceDataLoadingState());
    try {
      final response = await api.get(
        EndPoint.topHeadLines,
        queryParametiers: {
          ApiKeys.categoryKey: ApiKeys.scienceKey,
          ApiKeys.apiKey: ApiKeys.apiKeyValue,
        },
      );
      List<dynamic> articles = response['articles'];

      for (var article in articles) {
        AtricleModel atricleModel = AtricleModel.fromJson(article);
        scienceArticlList.add(atricleModel);
      }
      emit(GetScienceDataSuccessState());
    } on ServerException catch (e) {
      emit(GetScienceDataFailureState(errorMessage: e.errorModel.message));
    }
  }
}
