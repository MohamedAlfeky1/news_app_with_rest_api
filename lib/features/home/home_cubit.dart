import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:news_app/model/article_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final dio = Dio();

  Future<void> getHedlineData() async {
    try {
      emit(HomeLoading());

      final response = await dio.get(
        "https://newsapi.org/v2/everything",
        queryParameters: {
          'q': 'everything',
          "apiKey": "6a7cea1520b843238244c252b0539ebc"
        },
      );

      final articles = response.data["articles"] as List;
      final data = articles.map((e) => ArticleModel.fromJson(e)).toList();
      emit(HomeSuccess(data));
    } catch (e) {
      emit(HomeFailure(e.toString()));
    }
  }

  Future<void> searchEndPoint({required String query}) async {
    try {
      emit(HomeLoading());
      final response = await dio.get(
        "https://newsapi.org/v2/everything",
        queryParameters: {
          'q': query,
          "apiKey": "6a7cea1520b843238244c252b0539ebc"
        },
      );
      final articles = response.data["articles"] as List;
      final data = articles.map((e) => ArticleModel.fromJson(e)).toList();
      emit(HomeSuccess(data));
    } catch (e) {
      emit(HomeFailure(e.toString()));
    }
  }
}