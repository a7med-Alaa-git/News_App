abstract class NewsStates {}

class NewsInitialState extends NewsStates {}

class ChangeBottomNavBarState extends NewsStates {}

class GetDataLoadingState extends NewsStates {}

class GetDataSuccessState extends NewsStates {}

class GetDataFailureState extends NewsStates {
  final String errorMessage;

  new({required this.errorMessage});
}
