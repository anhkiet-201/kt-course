// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PaymentController on _PaymentControllerBase, Store {
  late final _$_isHandlingAtom =
      Atom(name: '_PaymentControllerBase._isHandling', context: context);

  bool get isHandling {
    _$_isHandlingAtom.reportRead();
    return super._isHandling;
  }

  @override
  bool get _isHandling => isHandling;

  @override
  set _isHandling(bool value) {
    _$_isHandlingAtom.reportWrite(value, super._isHandling, () {
      super._isHandling = value;
    });
  }

  late final _$subscribeAsyncAction =
      AsyncAction('_PaymentControllerBase.subscribe', context: context);

  @override
  Future<void> subscribe({required SubscriptionPlans plans}) {
    return _$subscribeAsyncAction.run(() => super.subscribe(plans: plans));
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
