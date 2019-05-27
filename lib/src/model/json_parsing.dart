import 'dart:convert' as json;
import 'movie.dart';

List<int> parse(String jsonString) {
  final parsed = json.jsonDecode(jsonString);
  final listOfItems = List<int>.from(parsed);
  return listOfItems;
}

Movie parseMovie(String jsonString) {
  final parsed = json.jsonDecode(jsonString);
  Movie movie = Movie.fromJson(parsed);
  return movie;
}