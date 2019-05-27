/*
{
      "vote_count": 4001,
      "id": 299534,
      "video": false,
      "vote_average": 8.6,
      "title": "Avengers: Endgame",
      "popularity": 482.931,
      "poster_path": "/or06FN3Dka5tukK1e9sl16pB3iy.jpg",
      "original_language": "en",
      "original_title": "Avengers: Endgame",
      "genre_ids": [
        12,
        878,
        28
      ],
      "backdrop_path": "/7RyHsO4yDXtBv1zUU3mTpHeQ0d5.jpg",
      "adult": false,
      "overview": "After the devastating events of Avengers: Infinity War, the universe is in ruins due to the efforts of the Mad Titan, Thanos. With the help of remaining allies, the Avengers must assemble once more in order to undo Thanos' actions and restore order to the universe once and for all, no matter what consequences may be in store.",
      "release_date": "2019-04-24"
    }
 */

class Movie {
  final int id;
  final String title;
  final double popularity;
  final double voteAverage;
  final String overview;
  final String releaseDate;

  Movie({
    this.id,
    this.title,
    this.popularity,
    this.voteAverage,
    this.overview,
    this.releaseDate,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    if (json == null) return null;

    return Movie(
      id: json['id'],
      title: json['title'],
      overview: json['overview'],
      popularity: json['popularity'],
      releaseDate: json['releaseDate'],
      voteAverage: json['voteAverage'],
    );
  }
}
