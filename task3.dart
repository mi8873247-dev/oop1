
void main() {

  Movie m1 = Movie("Casino Royale", "Eon Productions",
      rating: "PG13");

  Movie m2 = Movie("Movie 2", "Studio 2");

  Movie m3 = Movie("Movie 3", "Studio 3",
      rating: "R");

  List<Movie> movies = [m1, m2, m3];

  List<Movie> result = Movie.getPG(movies);

  print(m1.title);
  print(m1.studio);
  print(m1.rating);

  for (int i = 0; i < result.length; i++) {
    print(result[i].title);
  }

}

class Movie {

  String title;
  String studio;
  String rating;

  Movie(this.title, this.studio, {this.rating = "PG"});

  static List<Movie> getPG(List<Movie> movies) {

    List<Movie> result = [];

    for (int i = 0; i < movies.length; i++) {

      if (movies[i].rating.contains("PG")) {
        result.add(movies[i]);
      }

    }

    return result;

  }

}
