import '../models/home_models.dart';

abstract class HomeState {
  const HomeState();
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeSuccess extends HomeState {
  const HomeSuccess({
    required this.content,
    required this.currentPromoPageIndex,
    required this.selectedBottomIndex,
  });

  final HomeContentModel content;
  final int currentPromoPageIndex;
  final int selectedBottomIndex;

  HomeSuccess copyWith({
    HomeContentModel? content,
    int? currentPromoPageIndex,
    int? selectedBottomIndex,
  }) {
    return HomeSuccess(
      content: content ?? this.content,
      currentPromoPageIndex: currentPromoPageIndex ?? this.currentPromoPageIndex,
      selectedBottomIndex: selectedBottomIndex ?? this.selectedBottomIndex,
    );
  }
}

class HomeFailure extends HomeState {
  const HomeFailure({required this.message});

  final String message;
}

