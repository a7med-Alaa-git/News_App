abstract class NewsStates {}

class NewsInitialState extends NewsStates {}

class ChangeBottomNavBarState extends NewsStates {}

class GetBusinessDataLoadingState extends NewsStates {}

class GetBusinessDataSuccessState extends NewsStates {}

class GetBusinessDataFailureState extends NewsStates {
  final String errorMessage;

  new({required this.errorMessage});
}

class GetScienceDataLoadingState extends NewsStates {}

class GetScienceDataSuccessState extends NewsStates {}

class GetScienceDataFailureState extends NewsStates {
  final String errorMessage;

  new({required this.errorMessage});
}


class GetSportsDataLoadingState extends NewsStates {}

class GetSportsDataSuccessState extends NewsStates {}

class GetSportsDataFailureState extends NewsStates {
  final String errorMessage;

  new({required this.errorMessage});
}


class GetGeneralDataLoadingState extends NewsStates {}

class GetGeneralDataSuccessState extends NewsStates {}

class GetGeneralDataFailureState extends NewsStates {
  final String errorMessage;

  new({required this.errorMessage});
}
