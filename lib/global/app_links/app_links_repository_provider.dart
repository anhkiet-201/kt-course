// ignore_for_file: non_constant_identifier_names

import 'package:kt_course/core/di/injector.dart';
import 'package:kt_course/global/app_links/repository/app_links_repository.dart';

mixin AppLinksRepositoryProvider {
  AppLinksRepository get app_linksRepository => injector.get<AppLinksRepository>();
}