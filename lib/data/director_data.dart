import 'package:praktikum_2/model/director_model.dart';
import 'package:praktikum_2/model/film_model.dart';

final List<DirectorModel> directorList = [
  DirectorModel(
    name: 'Christopher Nolan',
    profileImage: 'https://upload.wikimedia.org/wikipedia/commons/9/95/Christopher_Nolan_Cannes_2018.jpg',
    movies: [
      FilmModel(title: 'Interstellar', genre: 'Sci-Fi', imageUrl: 'https://upload.wikimedia.org/wikipedia/en/b/bc/Interstellar_film_poster.jpg', relatedFilms: ['Interstellar', 'Tenet', 'Shutter Island', 'The Matrix']),
      FilmModel(title: 'Inception', genre: 'Sci-Fi', imageUrl: 'https://image.tmdb.org/t/p/w500/edv5CZvWj09upOsy2Y6IwDhK8bt.jpg', relatedFilms: ['Inception', 'The Martian', '2001: A Space Odyssey', 'Gravity']),
      FilmModel(title: 'The Dark Knight', genre: 'Action', imageUrl: 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg', relatedFilms: ['Batman Begins', 'The Dark Knight Rises', 'Joker', 'The Batman']),
      FilmModel(title: 'Oppenheimer', genre: 'Drama', imageUrl: 'https://upload.wikimedia.org/wikipedia/en/4/4a/Oppenheimer_%28film%29.jpg', relatedFilms: ['The Imitation Game', 'Dunkirk', 'A Beautiful Mind', 'Darkest Hour']),
      FilmModel(title: 'Tenet', genre: 'Sci-Fi', imageUrl: 'https://image.tmdb.org/t/p/w500/k68nPLbIST6NP96JmTxmZijEvCA.jpg', relatedFilms: ['Inception', 'Looper', 'Interstellar', 'Source Code']),
      FilmModel(title: 'Memento', genre: 'Thriller', imageUrl: 'https://image.tmdb.org/t/p/w500/fKTPH2WvH8nHTXeBYBVhawtRqtR.jpg', relatedFilms: ['Shutter Island', 'Fight Club', 'Gone Girl', 'Se7en']),
      FilmModel(title: 'Batman Begins', genre: 'Action', imageUrl: 'https://image.tmdb.org/t/p/w500/4MpN4kIEqUjW8OPtOQJXlTdHiJV.jpg', relatedFilms: ['The Dark Knight', 'The Dark Knight Rises', 'Batman v Superman', 'Joker']),
      FilmModel(title: 'The Dark Knight Rises', genre: 'Action', imageUrl: 'https://image.tmdb.org/t/p/w500/hr0L2aueqlP2BYUblTTjmtn0hw4.jpg', relatedFilms: [ 'The Dark Knight', 'Batman Begins', 'The Batman', 'Joker'],),
    ],
  ),
  DirectorModel(
    name: 'Quentin Tarantino',
    profileImage: 'https://upload.wikimedia.org/wikipedia/commons/0/0b/Quentin_Tarantino_by_Gage_Skidmore.jpg',
    movies: [
      FilmModel(title: 'Pulp Fiction', genre: 'Crime', imageUrl: 'https://image.tmdb.org/t/p/w500/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg', relatedFilms: ['Reservoir Dogs', 'Jackie Brown', 'Snatch', 'The Big Lebowski']),
      FilmModel(title: 'Kill Bill', genre: 'Action', imageUrl: 'https://image.tmdb.org/t/p/w500/v7TaX8kXMXs5yFFGR41guUDNcnB.jpg', relatedFilms: ['John Wick', 'The Raid', 'Lady Snowblood', 'Death Proof']),
      FilmModel(title: 'Django Unchained', genre: 'Drama', imageUrl: 'https://upload.wikimedia.org/wikipedia/en/8/8b/Django_Unchained_Poster.jpg', relatedFilms: ['The Hateful Eight', 'Inglourious Basterds', 'No Country for Old Men', '3:10 to Yuma']),
      FilmModel(title: 'Inglourious Basterds', genre: 'War', imageUrl: 'https://image.tmdb.org/t/p/w500/7sfbEnaARXDDhKm0CZ7D7uc2sbo.jpg', relatedFilms: ['Django Unchained', 'Fury', '1917', 'Saving Private Ryan']),
      FilmModel(title: 'Once Upon a Time in Hollywood', genre: 'Comedy', imageUrl: 'https://image.tmdb.org/t/p/w500/8j58iEBw9pOXFD2L0nt0ZXeHviB.jpg', relatedFilms: ['La La Land', 'Babylon', 'Pulp Fiction', 'The Nice Guys']),
      FilmModel(title: 'Reservoir Dogs', genre: 'Crime', imageUrl: 'https://image.tmdb.org/t/p/w500/xi8Iu6qyTfyZVDVy60raIOYJJmk.jpg', relatedFilms: ['Pulp Fiction', 'Heat', 'The Departed', 'Goodfellas']),
    ],
  ),
  DirectorModel(
    name: 'Steven Spielberg',
    profileImage: 'https://media.themoviedb.org/t/p/w600_and_h900_face/tZxcg19YQ3e8fJ0pOs7hjlnmmr6.jpg',    
    movies: [
      FilmModel(title: 'Jurassic Park', genre: 'Sci-Fi', imageUrl: 'https://image.tmdb.org/t/p/w500/oU7Oq2kFAAlGqbU4VoAE36g4hoI.jpg', relatedFilms: ['Jurassic World', 'King Kong', 'Godzilla', 'The Lost World']),
      FilmModel(title: 'Jaws', genre: 'Thriller', imageUrl: 'https://media.themoviedb.org/t/p/w188_and_h282_face/lxM6kqilAdpdhqUl2biYp5frUxE.jpg', relatedFilms: ['The Meg', 'Deep Blue Sea', '47 Meters Down', 'Open Water']),
      FilmModel(title: 'Saving Private Ryan', genre: 'War', imageUrl: 'https://image.tmdb.org/t/p/w500/uqx37cS8cpHg8U35f9U5IBlrCV3.jpg', relatedFilms: ['1917', 'Dunkirk', 'Hacksaw Ridge', 'Fury']),
      FilmModel(title: 'E.T.', genre: 'Sci-Fi', imageUrl: 'https://image.tmdb.org/t/p/w500/5KCVkau1HEl7ZzfPsKAPM0sMiKc.jpg', relatedFilms: ['Super 8', 'Close Encounters of the Third Kind', 'The Iron Giant', 'Paul']),
      FilmModel(title: 'Ready Player One', genre: 'Sci-Fi', imageUrl: 'https://image.tmdb.org/t/p/w500/pU1ULUq8D3iRxl1fdX2lZIzdHuI.jpg', relatedFilms: ['Tron: Legacy', 'Free Guy', 'The Matrix', 'Alita: Battle Angel']),
    ],
  ),
  DirectorModel(
    name: 'James Cameron',
    profileImage: 'https://media.themoviedb.org/t/p/w600_and_h900_face/9NAZnTjBQ9WcXAQEzZpKy4vdQto.jpg',
    movies: [
      FilmModel(title: 'Avatar', genre: 'Sci-Fi', imageUrl: 'https://image.tmdb.org/t/p/w500/kyeqWdyUXW608qlYkRqosgbbJyK.jpg', relatedFilms: ['Avatar: The Way of Water', 'Dune', 'Interstellar', 'John Carter']),
      FilmModel(title: 'Titanic', genre: 'Drama', imageUrl: 'https://image.tmdb.org/t/p/w500/9xjZS2rlVxm8SFx8kPC3aIGCOYQ.jpg', relatedFilms: ['The Notebook', 'Atonement', 'Pearl Harbor', 'Romeo + Juliet']),
      FilmModel(title: 'Aliens', genre: 'Sci-Fi', imageUrl: 'https://image.tmdb.org/t/p/w500/r1x5JGpyqZU8PYhbs4UcrO1Xb6x.jpg', relatedFilms: ['Alien', 'Prometheus', 'Predator', 'Life']),
      FilmModel(title: 'Terminator 2', genre: 'Action', imageUrl: 'https://image.tmdb.org/t/p/w500/5M0j0B18abtBI5gi2RhfjjurTqb.jpg', relatedFilms: ['The Terminator', 'RoboCop', 'The Matrix', 'Total Recall']),
      FilmModel(title: 'The Terminator',genre: 'Action',imageUrl: 'https://image.tmdb.org/t/p/w500/qvktm0BHcnmDpul4Hz01GIazWPr.jpg', relatedFilms: [ 'Terminator 2', 'RoboCop', 'The Matrix', 'Total Recall',],),
    ],
  ),
  DirectorModel(
    name: 'Bong Joon-ho',
    profileImage: 'https://media.themoviedb.org/t/p/w600_and_h900_face/stwnTvZAoD8gEJEDHpDQyLCyDy5.jpg',
    movies: [
      FilmModel(title: 'Parasite', genre: 'Thriller', imageUrl: 'https://image.tmdb.org/t/p/w500/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg', relatedFilms: ['Burning', 'Memories of Murder', 'The Handmaiden', 'Shoplifters']),
      FilmModel(title: 'Snowpiercer', genre: 'Sci-Fi', imageUrl: 'https://media.themoviedb.org/t/p/w188_and_h282_face/kw6YQudA0TMcNmGUGy5XIw7zbnV.jpg', relatedFilms: ['Parasite', 'Children of Men', 'The Platform', 'Mad Max: Fury Road']),
      FilmModel(title: 'Okja', genre: 'Adventure', imageUrl: 'https://media.themoviedb.org/t/p/w188_and_h282_face/pHlRr2MfjK77VIIAO7p0R4jhsJI.jpg', relatedFilms: ['The Host', 'Paddington', 'Beasts of the Southern Wild', 'Life of Pi']),
      FilmModel(title: 'Memories of Murder', genre: 'Crime', imageUrl: 'https://media.themoviedb.org/t/p/w188_and_h282_face/jcgUjx1QcupGzjntTVlnQ15lHqy.jpg', relatedFilms: ['Zodiac', 'Se7en', 'Parasite', 'Prisoners']),
    ],
  ),
  DirectorModel(
    name: 'Wes Anderson',
    profileImage: 'https://media.themoviedb.org/t/p/w600_and_h900_face/s03CeUeC5yAXyB1acqP0zGNo2SC.jpg',
    movies: [
      FilmModel(title: 'The Grand Budapest Hotel', genre: 'Drama', imageUrl: 'https://media.themoviedb.org/t/p/w600_and_h900_face/eWdyYQreja6JGCzqHWXpWHDrrPo.jpg', relatedFilms: ['Isle Of Dogs', 'The Life Aquatic With Steve Zissou', 'Asteroid City', 'Moonrise Kingdom']),
      FilmModel(title: 'Fantastic Mr.Fox', genre: 'Adventure', imageUrl: 'https://media.themoviedb.org/t/p/w260_and_h390_face/euZyZb6iGreujYKrGyZHRddhUYh.jpg', relatedFilms: ['Parasite', 'Children of Men', 'The Platform', 'Mad Max: Fury Road']),
      FilmModel(title: 'Hotel Chevalier', genre: 'Romance', imageUrl: 'https://media.themoviedb.org/t/p/w600_and_h900_face/fiWLuGIUAcJtu2hs7KlcZ0O2Ix3.jpg', relatedFilms: ['The Royal Tenenbaums', 'Asteroid City', 'Moonrise Kingdom', 'The French Dispatch']),
      FilmModel(title: 'The Wonderful Story Of Henry Sugar', genre: 'Fantasy', imageUrl: 'https://media.themoviedb.org/t/p/w188_and_h282_face/jcgUjx1QcupGzjntTVlnQ15lHqy.jpg', relatedFilms: ['The Grand Budapest Hotel', 'The Phoenician Scheme', 'Fantastic Mr.Fox', 'The Royal Tenenbaums']),
    ],
  ),
];