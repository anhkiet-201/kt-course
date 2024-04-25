part of 'fire_store_query.dart';

extension on FirebaseFireStoreQuery {
  CollectionReference<Map<String, dynamic>> get _userCollection =>
      _fireStore.collection('User');

  CollectionReference<Map<String, dynamic>> get _artistCollection =>
      _fireStore.collection('Artist');

  CollectionReference<Map<String, dynamic>> get _songCollection =>
      _fireStore.collection('Song');

  CollectionReference<Map<String, dynamic>> get _plansCollection =>
      _fireStore.collection('SubscriptionPlans');
}
