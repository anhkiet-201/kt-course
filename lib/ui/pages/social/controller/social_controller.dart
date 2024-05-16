import 'dart:async';

import 'package:kt_course/core/model/native_sentiment/native_sentiment.dart';
import 'package:kt_course/core/model/sentiment/sentiment.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/ui/widgets/pagination_view/controller/pagination_view_controller.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'social_controller.g.dart';

class SocialController = _SocialControllerBase with _$SocialController;

abstract class _SocialControllerBase extends BaseController
    with Store, ApiRepositoryProvider {
  late final PaginationViewController<NativeSentiment, Sentiment>
      paginationController;

  bool _isInitalized = false;

  _SocialControllerBase() {
    paginationController = PaginationViewController(
      paginationDataCallable: FireNativePaginationData(
        dataCallable: (cursor) => apiRepository.getSentiments(
          cursor: cursor,
        ),
      ),
      isLazyInit: true,
    );
  }

  void init() {
    if(_isInitalized) return;
    _isInitalized = true;
    paginationController.lazyInit();
  }

  @override
  FutureOr onDispose() {}
}
