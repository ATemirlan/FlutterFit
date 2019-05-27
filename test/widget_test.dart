// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility that Flutter provides. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:reactive/main.dart';
import 'package:reactive/src/model/json_parsing.dart';

void main() {
  test("test json", () {
    const jsonString = "[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]";
    expect(parse(jsonString).first, 1);
  });

  test("test movie json", () {
    const jsonString = """{"vote_count": 4001,"id": 299534,"video": false,"vote_average": 8.6,"title": "Avengers: Endgame","popularity": 482.931,"poster_path": "/or06FN3Dka5tukK1e9sl16pB3iy.jpg","original_language": "en","original_title": "Avengers: Endgame","genre_ids": [12,878,28],"backdrop_path": "/7RyHsO4yDXtBv1zUU3mTpHeQ0d5.jpg","adult": false,"overview": "After the devastating events of Avengers: Infinity War, the universe is in ruins due to the efforts of the Mad Titan, Thanos. With the help of remaining allies, the Avengers must assemble once more in order to undo Thanos' actions and restore order to the universe once and for all, no matter what consequences may be in store.","release_date": "2019-04-24"}""";
    expect(parseMovie(jsonString).id, 299534);
  });
}
