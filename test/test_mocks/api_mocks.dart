import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mockito/mockito.dart';
import 'package:reactive/core/services/api_client.dart';

class FirestoreMock extends Mock implements Firestore {}

class QuerySnapshotMock extends Mock implements QuerySnapshot {}

class QueryMock extends Mock implements Query {}

class DocumentSnaphsotMock extends Mock implements DocumentSnapshot {
  Map mockData = Map<String, dynamic>();
  DocumentSnaphsotMock({this.mockData});

  set data(Map data) => this.mockData = data;

  @override 
  Map<String, dynamic> get data => mockData;
}

class CollectionReferenceMock extends Mock implements CollectionReference {}

class ApiClientMock extends Mock implements ApiClient {}