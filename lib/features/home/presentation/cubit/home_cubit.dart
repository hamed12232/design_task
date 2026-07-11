import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/home_models.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit()
      : promoController = PageController(initialPage: _initialPromoPage),
        super(const HomeInitial()) {
    _promoTimer = Timer.periodic(const Duration(seconds: 2), (_) => _advancePromo());
  }

  static const int _initialPromoPage = 1000;
  final PageController promoController;
  Timer? _promoTimer;

  Future<void> loadHome() async {
    emit(const HomeLoading());

    try {
      final content = HomeMockData.content;
      emit(
        HomeSuccess(
          content: content,
          currentPromoPageIndex: _initialPromoPage,
          selectedBottomIndex: 0,
        ),
      );
    } catch (error) {
      emit(HomeFailure(message: error.toString()));
    }
  }

  void onPromoPageChanged(int pageIndex) {
    final state = this.state;
    if (state is HomeSuccess) {
      emit(state.copyWith(currentPromoPageIndex: pageIndex));
    }
  }

  void onBottomNavigationSelected(int index) {
    final state = this.state;
    if (state is HomeSuccess) {
      emit(state.copyWith(selectedBottomIndex: index));
    }
  }

  void _advancePromo() {
    final state = this.state;
    if (state is! HomeSuccess || state.content.promoBanners.length <= 1) {
      return;
    }

    if (!promoController.hasClients) {
      return;
    }

    final nextPage = state.currentPromoPageIndex + 1;
    promoController.animateToPage(
      nextPage,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
    emit(state.copyWith(currentPromoPageIndex: nextPage));
  }

  @override
  Future<void> close() {
    _promoTimer?.cancel();
    promoController.dispose();
    return super.close();
  }
}
