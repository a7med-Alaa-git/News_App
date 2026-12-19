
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

  Future<List<AtricleModel>> getBusinessData() async {
    try {
      emit(GetBusinessDataLoadingState());
      if (businessArticlList.isEmpty) {
        final response = await api.get(
          EndPoint.topHeadLines,
          queryParametiers: {
            ApiKeys.categoryKey: ApiKeys.businessKey,
            ApiKeys.apiKey: ApiKeys.apiKeyValue,
          },
        );
        emit(GetBusinessDataSuccessState());
        List<dynamic> articles = response['articles'];
        for (var article in articles) {
          AtricleModel atricleModel = AtricleModel.fromJson(article);
          businessArticlList.add(atricleModel);
        }
      } else {
        emit(GetBusinessDataSuccessState());
      }
    } on ServerException catch (e) {
      emit(GetBusinessDataFailureState(errorMessage: e.errorModel.message));
    }
    return businessArticlList;
  }

  Future<List<AtricleModel>> getGeneralData() async {
    try {
      emit(GetGeneralDataLoadingState());
      if (generalArticlList.isEmpty) {
        final response = await api.get(
          EndPoint.topHeadLines,
          queryParametiers: {
            ApiKeys.categoryKey: ApiKeys.generalKey,
            ApiKeys.apiKey: ApiKeys.apiKeyValue,
          },
        );
        emit(GetGeneralDataSuccessState());
        List<dynamic> articles = response['articles'];
        for (var article in articles) {
          AtricleModel atricleModel = AtricleModel.fromJson(article);
          generalArticlList.add(atricleModel);
        }
      } else {
        emit(GetGeneralDataSuccessState());
      }
    } on ServerException catch (e) {
      emit(GetGeneralDataFailureState(errorMessage: e.errorModel.message));
    }
    return generalArticlList;
  }

  Future<List<AtricleModel>> getSportsData() async {
    try {
      emit(GetSportsDataLoadingState());
      if (sportsArticlList.isEmpty) {
        final response = await api.get(
          EndPoint.topHeadLines,
          queryParametiers: {
            ApiKeys.categoryKey: ApiKeys.sportsKey,
            ApiKeys.apiKey: ApiKeys.apiKeyValue,
          },
        );
        emit(GetSportsDataSuccessState());
        List<dynamic> articles = response['articles'];
        for (var article in articles) {
          AtricleModel atricleModel = AtricleModel.fromJson(article);
          sportsArticlList.add(atricleModel);
        }
      } else {
        emit(GetSportsDataSuccessState());
      }
    } on ServerException catch (e) {
      emit(GetSportsDataFailureState(errorMessage: e.errorModel.message));
    }
    return sportsArticlList;
  }









  Future<List<AtricleModel>> getScienceData() async {
    try {
      emit(GetScienceDataLoadingState());

      if (scienceArticlList.isEmpty) {
        final response = await api.get(
          EndPoint.topHeadLines,
          queryParametiers: {
            ApiKeys.categoryKey: ApiKeys.scienceKey,
            ApiKeys.apiKey: ApiKeys.apiKeyValue,
          },
        );
        emit(GetScienceDataSuccessState());
        List<dynamic> articles = response['articles'];
        for (var article in articles) {
          AtricleModel atricleModel = AtricleModel.fromJson(article);
          scienceArticlList.add(atricleModel);
        }
      } else {
        emit(GetScienceDataSuccessState());
      }
    } on ServerException catch (e) {
      emit(GetScienceDataFailureState(errorMessage: e.errorModel.message));
    }
    return scienceArticlList;
  }
}
